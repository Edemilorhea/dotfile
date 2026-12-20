# OpenCode over ssh reads the server's clipboard, so a Windows clipboard image cannot be pasted.
# This script uploads the clipboard image to the server and copies the remote path to the clipboard.
# The target host is auto-detected from the ssh.exe running in the foreground window (falls back to
# the only ssh.exe; errors if several are running; then the default host); -Target overrides.
# `pimg` (PowerShell profile / Nushell) copies the path; with -Paste (PowerToys Alt+Shift+V,
# run: pwsh.exe -NoProfile -STA -WindowStyle Hidden -File <this script> -Paste) it also pastes the path into the focused terminal and restores the image.
param(
    [string]$Target,
    [string]$RemoteDir = '/tmp/opencode',
    [switch]$Paste
)

$ErrorActionPreference = 'Stop'
$DefaultTarget = 'root@76.13.195.120'
$logDir = Join-Path $env:LOCALAPPDATA 'paste-image-over-ssh'
$log = Join-Path $logDir 'paste-image.log'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null

function Write-Log([string]$Message) {
    Add-Content -Path $log -Value ("{0:yyyy-MM-dd HH:mm:ss} {1}" -f (Get-Date), $Message)
}

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type -Namespace Win32 -Name Native -MemberDefinition @'
[DllImport("user32.dll")] public static extern short GetAsyncKeyState(int vKey);
[DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint processId);
'@

# Parse an ssh.exe command line into options + destination (no remote command).
function Get-SshArgs([string]$CommandLine) {
    if (-not $CommandLine) { return $null }
    $tokens = @([regex]::Matches($CommandLine, '"([^"]*)"|(\S+)') | ForEach-Object {
            if ($_.Groups[1].Success) { $_.Groups[1].Value } else { $_.Groups[2].Value }
        })
    if ($tokens.Count -lt 2) { return $null }
    $valueOpts = 'BbcDEeFIiJLlmOoPpQRSWw'
    $keepOpts = 'cFiJlmop'
    $result = [System.Collections.Generic.List[string]]::new()
    for ($i = 1; $i -lt $tokens.Count; $i++) {
        $t = $tokens[$i]
        if ($t.Length -gt 1 -and $t[0] -eq '-') {
            $c = $t[1]
            if ($valueOpts.Contains([string]$c)) {
                $keep = $keepOpts.Contains([string]$c)
                if ($t.Length -eq 2) {
                    $i++
                    if ($keep -and $i -lt $tokens.Count) { $result.Add($t); $result.Add($tokens[$i]) }
                }
                elseif ($keep) { $result.Add($t) }
            }
            else {
                $flags = (($t.Substring(1).ToCharArray() | Where-Object { $_ -eq '4' -or $_ -eq '6' }) -join '')
                if ($flags) { $result.Add("-$flags") }
            }
            continue
        }
        $result.Add($t)
        return , $result.ToArray()
    }
    return $null
}

function Resolve-SshArgs {
    if ($Target) { return @{ Source = 'param'; Args = @($Target) } }
    $procs = @(Get-CimInstance Win32_Process -Property ProcessId, ParentProcessId, Name, CommandLine, CreationDate)
    $ssh = @($procs | Where-Object { $_.Name -eq 'ssh.exe' })

    $fgPid = [uint32]0
    $hwnd = [Win32.Native]::GetForegroundWindow()
    if ($hwnd -ne [IntPtr]::Zero) { [void][Win32.Native]::GetWindowThreadProcessId($hwnd, [ref]$fgPid) }
    if ($fgPid -ne 0) {
        $visited = [System.Collections.Generic.HashSet[uint32]]::new()
        $queue = [System.Collections.Generic.Queue[uint32]]::new()
        [void]$visited.Add($fgPid)
        $queue.Enqueue($fgPid)
        while ($queue.Count -gt 0) {
            $cur = $queue.Dequeue()
            foreach ($p in $procs) {
                if ($p.ParentProcessId -eq $cur -and $visited.Add([uint32]$p.ProcessId)) { $queue.Enqueue([uint32]$p.ProcessId) }
            }
        }
        $cands = $ssh | Where-Object { $visited.Contains([uint32]$_.ProcessId) -and $_.ProcessId -ne $fgPid } | Sort-Object CreationDate -Descending
        foreach ($c in $cands) {
            $a = Get-SshArgs $c.CommandLine
            if ($a) { return @{ Source = 'foreground'; Args = $a } }
        }
    }
    $fgName = ($procs | Where-Object { $_.ProcessId -eq $fgPid }).Name
    Write-Log "foreground: pid=$fgPid name=$fgName ssh-count=$($ssh.Count)"

    $parsed = [System.Collections.Generic.List[object]]::new()
    foreach ($c in $ssh) {
        $a = Get-SshArgs $c.CommandLine
        if ($a) { $parsed.Add($a) }
    }
    if ($parsed.Count -eq 1) { return @{ Source = 'only-ssh'; Args = $parsed[0] } }
    if ($parsed.Count -gt 1) {
        throw "foreground '$fgName' (pid $fgPid) has no ssh; $($parsed.Count) ssh sessions running. Use -Target."
    }
    return @{ Source = 'default'; Args = @($DefaultTarget) }
}

function ConvertTo-ArgText([string]$Value) {
    if ($Value -eq '' -or $Value -match '[\s"]') { return '"' + ($Value -replace '"', '\"') + '"' }
    return $Value
}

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

    $resolved = Resolve-SshArgs
    $sshArgs = @($resolved.Args)
    $dest = $sshArgs -join ' '
    Write-Log "target: $($resolved.Source) $dest"

    $remoteCmd = "mkdir -p '$RemoteDir' && cat > '$remote'"
    $argLine = (@('-o', 'BatchMode=yes', '-o', 'ConnectTimeout=10') + $sshArgs + @($remoteCmd) | ForEach-Object { ConvertTo-ArgText $_ }) -join ' '
    $p = Start-Process -FilePath ssh.exe -ArgumentList $argLine -RedirectStandardInput $local -NoNewWindow -Wait -PassThru
    if ($p.ExitCode -ne 0) { throw "ssh upload to $dest failed (exit $($p.ExitCode))" }

    if ($Paste) {
        $deadline = (Get-Date).AddSeconds(2)
        while ((Get-Date) -lt $deadline) {
            $down = 0x12, 0x10, 0x11, 0x5B | Where-Object { [Win32.Native]::GetAsyncKeyState($_) -band 0x8000 }
            if (-not $down) { break }
            Start-Sleep -Milliseconds 20
        }
        [System.Windows.Forms.Clipboard]::SetText($remote)
        [System.Windows.Forms.SendKeys]::SendWait('^+v')
        Start-Sleep -Milliseconds 300
        [System.Windows.Forms.Clipboard]::SetImage($image)
        Write-Log "pasted $remote (on $dest)"
    }
    else {
        [System.Windows.Forms.Clipboard]::SetText($remote)
        Write-Log "uploaded $remote (on $dest)"
        Write-Host "Copied $remote (on $dest). Paste it in OpenCode with Ctrl+Shift+V"
    }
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
