# OpenCode over ssh reads the server's clipboard, so a Windows clipboard image cannot be pasted.
# This script uploads the clipboard image to the server and copies the remote path to the clipboard.
# Run it with the `pimg` function in the PowerShell profile; after it finishes, paste the path into OpenCode with Ctrl+Shift+V.
param(
    [Parameter(Mandatory)][string]$Target,
    [string]$RemoteDir = '/tmp/opencode'
)

$ErrorActionPreference = 'Stop'
$logDir = Join-Path $env:LOCALAPPDATA 'paste-image-over-ssh'
$log = Join-Path $logDir 'paste-image.log'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null

function Write-Log([string]$Message) {
    Add-Content -Path $log -Value ("{0:yyyy-MM-dd HH:mm:ss} {1}" -f (Get-Date), $Message)
}

Add-Type -AssemblyName System.Windows.Forms, System.Drawing

$local = $null
try {
    if (-not [System.Windows.Forms.Clipboard]::ContainsImage()) {
        Write-Log 'no image in clipboard'
        [System.Media.SystemSounds]::Beep.Play()
        Write-Host 'No image in the clipboard.' -ForegroundColor Yellow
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

    [System.Windows.Forms.Clipboard]::SetText($remote)
    Write-Log "uploaded $remote"
    Write-Host "Copied $remote. Paste it in OpenCode with Ctrl+Shift+V"
}
catch {
    Write-Log "ERROR: $($_.Exception.Message)"
    [System.Media.SystemSounds]::Hand.Play()
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
finally {
    if ($local) { Remove-Item -LiteralPath $local -Force -ErrorAction SilentlyContinue }
}
