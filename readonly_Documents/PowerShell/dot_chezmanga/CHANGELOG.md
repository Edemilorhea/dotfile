# PowerShell Chezmoi Changelog

## 2026-08-21T21:26:29+08:00 - Initialize management scope

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `.`
- Summary: Added a dedicated marker and changelog for the PowerShell profile.
- Important records:
  - The nearest ancestor marker owns future records; nested markers take precedence.
  - The source remains readonly through the existing chezmoi source attribute.
- Portability: Existing ignore rules apply this profile only when PowerShell synchronization is enabled on Windows.
- Chezmoi: Added and managed as `dot_chezmanga/CHANGELOG.md`.
- Verification: `chezmoi source-path` resolved the target, scoped apply created it, and scoped diff was empty.

## 2026-08-29T02:34:20+08:00 - Report foreground commands to psmux

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `Microsoft.PowerShell_profile.ps1`
- Summary: Added PowerShell shell integration so psmux can distinguish the PowerShell prompt from a foreground OpenCode process.
- Important records:
  - The Enter handler reports the submitted command through `WEZTERM_PROG` before PSReadLine accepts it.
  - The prompt wrapper sends `OSC 133;A` after rendering the existing Oh My Posh and zoxide prompt, which clears the completed command without replacing the prompt.
  - The integration is enabled only in interactive ConsoleHost sessions that have a `TMUX` environment variable.
- Portability: The integration is confined to the existing Windows PowerShell profile and uses terminal OSC sequences already understood by psmux.
- Chezmoi: Updated the managed source first and applied only the PowerShell profile target.
- Verification: The PowerShell parser accepted the profile; an isolated psmux session reported `pwsh` at the prompt, `opencode` while a test command ran, and `pwsh` again after it completed; the user confirmed image paste in `psmux -> pwsh -> opencode`.

## 2026-08-29T15:53:01+08:00 - Manage PowerShell host settings

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `powershell.config.json`
- Summary: Added the PowerShell host settings that select the `RemoteSigned` execution policy and enable the `PSFeedbackProvider` experimental feature.
- Important records:
  - This file contains user-authored PowerShell host behavior and no credentials or machine-specific paths.
- Portability: Existing ignore rules deploy the file only on Windows when PowerShell synchronization is enabled.
- Chezmoi: Added the existing target as a readonly managed source file.
- Verification: The target-to-source mapping resolved after the scoped add; scoped apply and JSON parsing completed successfully.

## 2026-09-25T14:42:06+08:00 - Make the oc alias portable

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: `Microsoft.PowerShell_profile.ps1`
- Summary: The `oc` alias pointed at `C:\Users\tc_tseng\.config\opencode-wrapper.ps1`, a path that exists only on this machine. It now uses `$HOME` and is defined only when the wrapper exists.
- Important records:
  - `~/.config/opencode-wrapper.ps1` is not managed by chezmoi and exists only on this machine (last changed 2026-05-06). Other machines simply have no `oc` alias.
- Portability: No hard-coded user path remains for this alias.
- Chezmoi: Updated the profile source and applied it.
- Verification: The profile parses; the deployed profile contains the guarded alias.
## 2026-12-20T02:51:58+08:00 - pimg: send a clipboard image to OpenCode over SSH

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64 (authored remotely; runs on Windows)
- Scope: `Microsoft.PowerShell_profile.ps1`, `Scripts/paste-image-over-ssh.ps1`
- Summary: `pimg [-Target user@host]` uploads the Windows clipboard image with `scp` to `/tmp/opencode/` on the server (default `root@76.13.195.120`) and puts the remote path on the clipboard; paste it in OpenCode with Ctrl+Shift+V.
- Important records:
  - OpenCode in noctty -> ssh -> tmux reads the server clipboard, which has no display, so a Windows clipboard image cannot reach it through the terminal.
  - Requires key-based SSH login (`BatchMode=yes`). Each run logs to `%LOCALAPPDATA%/paste-image-over-ssh/paste-image.log`.
  - Replaces a GlazeWM `Alt+Shift+V` binding from commit 8cbe8b0; the user wants the window manager kept out of it.
- Portability: Default target is a literal; pass `-Target` for another host.
- Chezmoi: Moved the script from `.glzr/glazewm/scripts/` and updated the managed profile.
- Verification: PowerShell parser reports no errors. Not run on Windows.

## 2026-12-20T02:56:20+08:00 - pimg: PowerToys hotkey mode

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64 (authored remotely; runs on Windows)
- Scope: `Scripts/paste-image-over-ssh.ps1`, `Microsoft.PowerShell_profile.ps1`
- Summary: The script owns the default target and gains `-Paste`: after the upload it waits for the hotkey modifiers to be released, pastes the remote path with Ctrl+Shift+V, and restores the image. `pimg` forwards its arguments. Nushell has a matching `pimg`.
- Important records:
  - Hotkey is set by hand in PowerToys Keyboard Manager on each machine (PowerToys rewrites its own settings, so chezmoi does not manage it): Alt+Shift+V runs `pwsh.exe -NoProfile -STA -WindowStyle Hidden -File %USERPROFILE%\Documents\PowerShell\Scripts\paste-image-over-ssh.ps1 -Paste`.
- Portability: Default target `root@76.13.195.120`; pass `-Target` to override.
- Chezmoi: Updated managed sources.
- Verification: PowerShell parser reports no errors. Not run on Windows.

## 2026-12-20T02:59:20+08:00 - pimg: auto-detect the SSH target

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64 (authored remotely; runs on Windows)
- Scope: `Scripts/paste-image-over-ssh.ps1`
- Summary: The upload target is now resolved per run: `-Target`, else the newest `ssh.exe` under the foreground window, else the newest `ssh.exe` system-wide, else `root@76.13.195.120`. The detected ssh command line is reused (keeps `-p -i -J -F -l -o -c -m`, drops forwardings and the remote command), and the upload is one `ssh ... "mkdir -p ... && cat > ..."` with the PNG on stdin.
- Important records:
  - Several ssh sessions inside one terminal window (tabs, splits, psmux panes) cannot be told apart; the newest one wins. A reverse-tunnel clipboard bridge was discussed as the full fix.
  - Each run logs `target: <source> <args>` to `%LOCALAPPDATA%/paste-image-over-ssh/paste-image.log`.
- Portability: No new paths.
- Chezmoi: Updated managed source.
- Verification: PowerShell parser reports no errors. Not run on Windows.

## 2026-12-21T01:02:35+08:00 - pimg: refuse to guess among several ssh sessions

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `Scripts/paste-image-over-ssh.ps1`
- Summary: When the foreground window has no `ssh.exe` beneath it, the script no longer falls back to the newest `ssh.exe`. It uses the only running ssh session (`only-ssh`), errors with the Hand sound when several are running, and uses the default host when none is running.
- Important records:
  - Each run that misses the foreground check logs `foreground: pid=... name=... ssh-count=...` to diagnose why the foreground match failed (ssh outside the terminal's process tree vs. the script stealing focus).
  - Parsed ssh arguments are kept in a `List[object]` so a single session's argument array is not unrolled into a string.
- Portability: No new paths.
- Chezmoi: Edited the target, then re-added it to the managed source.
- Verification: PowerShell parser reports no errors; LF line endings. Hotkey behavior not yet tested.
