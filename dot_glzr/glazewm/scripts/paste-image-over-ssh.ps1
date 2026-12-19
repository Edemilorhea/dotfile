# OpenCode over ssh reads the server's clipboard, so a Windows clipboard image cannot be pasted.
# This script uploads the clipboard image to the server and pastes the remote path into the terminal.
# Invoked by a GlazeWM hotkey: pwsh -STA -File paste-image-over-ssh.ps1 -Target root@host
param(
    [Parameter(Mandatory)][string]$Target,
    [string]$RemoteDir = '/tmp/opencode'
)

$ErrorActionPreference = 'Stop'
$logDir = Join-Path $env:LOCALAPPDATA 'glazewm'
$log = Join-Path $logDir 'paste-image.log'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null

function Write-Log([string]$Message) {
    Add-Content -Path $log -Value ("{0:yyyy-MM-dd HH:mm:ss} {1}" -f (Get-Date), $Message)
}

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type -Namespace Win32 -Name Keys -MemberDefinition '[DllImport("user32.dll")] public static extern short GetAsyncKeyState(int vKey);'

$local = $null
try {
    if (-not [System.Windows.Forms.Clipboard]::ContainsImage()) {
        Write-Log 'no image in clipboard'
        [System.Media.SystemSounds]::Beep.Play()
        exit 0
    }

    $image = [System.Windows.Forms.Clipboard]::GetImage()
    $name = 'clip-{0:yyyyMMdd-HHmmss}.png' -f (Get-Date)
    $local = Join-Path $env:TEMP $name
    $remote = "$RemoteDir/$name"
    $image.Save($local, [System.Drawing.Imaging.ImageFormat]::Png)

    ssh.exe -o BatchMode=yes -o ConnectTimeout=10 $Target "mkdir -p '$RemoteDir'"
    if ($LASTEXITCODE -ne 0) { throw "ssh mkdir failed (exit $LASTEXITCODE)" }
    scp.exe -q -o BatchMode=yes -o ConnectTimeout=10 $local "${Target}:${remote}"
    if ($LASTEXITCODE -ne 0) { throw "scp failed (exit $LASTEXITCODE)" }

    # Wait for the hotkey modifiers to be released so they do not mix with the pasted keys.
    $deadline = (Get-Date).AddSeconds(2)
    while ((Get-Date) -lt $deadline) {
        $down = 0x12, 0x10, 0x11, 0x5B | Where-Object { [Win32.Keys]::GetAsyncKeyState($_) -band 0x8000 }
        if (-not $down) { break }
        Start-Sleep -Milliseconds 20
    }

    [System.Windows.Forms.Clipboard]::SetText($remote)
    [System.Windows.Forms.SendKeys]::SendWait('^+v')
    Start-Sleep -Milliseconds 300
    [System.Windows.Forms.Clipboard]::SetImage($image)
    Write-Log "uploaded $remote"
}
catch {
    Write-Log "ERROR: $($_.Exception.Message)"
    [System.Media.SystemSounds]::Hand.Play()
    exit 1
}
finally {
    if ($local) { Remove-Item -LiteralPath $local -Force -ErrorAction SilentlyContinue }
}
