# GlazeWM Chezmoi Changelog

## 2026-08-21T21:26:29+08:00 - Initialize management scope

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `.`
- Summary: Added a dedicated marker and changelog for GlazeWM configuration and helper scripts.
- Important records:
  - The nearest ancestor marker owns future records; nested markers take precedence.
  - The marker requires evaluation and does not automatically approve every descendant.
- Portability: Existing ignore rules limit `.glzr` configuration to Windows targets.
- Chezmoi: Added and managed as `dot_chezmanga/CHANGELOG.md`.
- Verification: `chezmoi source-path` resolved the target, scoped apply created it, and scoped diff was empty.

## 2026-08-22T14:33:16+08:00 - Make window cycling portable

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: Replaced the hard-coded user profile in the Alt+bracket window-cycling commands with the current chezmoi home directory.
- Important records:
  - The rendered path remains quoted so Windows home directories containing spaces are supported.
  - The helper still requires `node.exe`, `glazewm`, and `wscript.exe` to be available through `PATH`.
- Portability: The template normalizes `.chezmoi.homeDir` to Windows backslashes for each target machine.
- Chezmoi: Renamed the source to `config.yaml.tmpl` and kept the rendered target at `config.yaml`.
- Verification: The template rendered the current home directory correctly; scoped apply and synchronization checks completed successfully.

## 2026-08-24T18:59:20+08:00 - Add work-area refresh shortcut

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: Extended `Alt+Shift+W` to refresh the Windows work area before redrawing GlazeWM windows.
- Important records:
  - The existing redraw shortcut was reused to avoid adding another key combination.
  - The helper runs hidden through `wscript.exe` and does not restart GlazeWM.
- Portability: The template renders the helper path from `.chezmoi.homeDir` with Windows path separators.
- Chezmoi: Updated the existing managed `config.yaml.tmpl` source and applied the rendered target.
- Verification: GlazeWM reloaded the configuration successfully, and the background refresh helper exited successfully against the running instance.

## 2026-08-26T13:03:50+08:00 - Restore Zebar space after resume

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `refresh-work-area.ps1`
- Summary: Extended the existing refresh shortcut to re-register each Zebar main widget as a 40px Windows AppBar before GlazeWM refreshes its monitor work areas.
- Important records:
  - After resume, Zebar remained visible but Windows reported no top-edge reservation on any monitor.
  - The helper reuses the existing Zebar window handles and does not start, stop, or cover Zebar with an always-on-top window.
  - The AppBar registration remains owned by the Zebar windows after the one-shot helper exits; no persistent helper process is required.
- Portability: The helper discovers monitors from the active Zebar windows; the 40px reservation matches the managed 36px bar with 2px margins.
- Chezmoi: Updated the existing managed refresh helper and retained the original Zebar dock and GlazeWM gap configuration.
- Verification: A reversible runtime test removed and restored all three AppBar registrations, kept the Zebar PID unchanged, and preserved a 40px top work area for at least 15 seconds; a physical sleep/resume cycle was not performed.

## 2026-08-26T20:04:48+08:00 - Restore mixed-DPI work areas

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `refresh-work-area.ps1`
- Summary: Removed the helper's external AppBar registration so Zebar exclusively manages its native dock reservation on each monitor.
- Important records:
  - The helper mixed system-DPI monitor coordinates with Per-Monitor-aware Zebar windows, which expanded the 150% portrait monitor reservation to 186 physical pixels.
  - Restarting Zebar removed the malformed AppBar state and restored native DPI-scaled reservations without changing the GlazeWM refresh behavior.
- Portability: The helper no longer calculates monitor geometry or assumes a fixed physical AppBar height across mixed-DPI displays.
- Chezmoi: Restored the managed refresh helper to its notification-only implementation and applied it to the current machine.
- Verification: PowerShell parsing passed; the helper exited successfully; GlazeWM reported 60px and 49px native top reservations on the 150% and 125% monitors; source and target remained synchronized with LF line endings.

## 2026-08-27T10:15:15+08:00 - Add full GlazeWM restart

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`, `restart-glazewm.ps1`, `restart-glazewm.vbs`
- Summary: Replaced the `Alt+Shift+W` notification refresh with a hidden, coordinated restart of GlazeWM and Zebar so Windows can rebuild each docked work area.
- Important records:
  - A named mutex prevents overlapping restarts when the shortcut is pressed repeatedly.
  - The helper records the original GlazeWM, watcher, and Zebar processes, requests `wm-exit`, and force-stops only matching original process instances if graceful shutdown times out.
  - Restart success requires Zebar to be running and every GlazeWM monitor to report a top work-area reservation; failures are appended to `%LOCALAPPDATA%\glazewm\restart.log`.
  - The notification-only `refresh-work-area` helpers remain managed but are no longer bound to a shortcut.
- Portability: The config template renders the home directory for the launcher, while the launcher resolves the target script through `%USERPROFILE%`; runtime commands still require `glazewm`, `pwsh.exe`, and `wscript.exe` on `PATH`.
- Chezmoi: Added and applied both restart helpers, updated the existing config template, and kept all changes scoped to the GlazeWM management root.
- Verification: PowerShell parsing passed; GlazeWM accepted `wm-reload-config`; one launcher run replaced the GlazeWM, watcher, and both Zebar PIDs and reported a 40px top reservation on all three monitors; scoped chezmoi status and diff were clean; source and target helper hashes matched with LF line endings. A physical sleep/resume scenario was not run.

## 2026-08-27T14:19:57+08:00 - Hide Zebar shutdown console

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`, `stop-zebar.vbs`, `restart-glazewm.ps1`
- Summary: Replaced the direct Zebar `taskkill.exe` shutdown command with a hidden WScript launcher so full restart and normal GlazeWM exit do not flash a console window.
- Important records:
  - `wscript.exe //B` starts the launcher without a console or interactive alerts.
  - `WScript.Shell.Run` uses window style `0` and waits for the hidden `taskkill.exe` process to finish.
  - Restart readiness now requires the post-restart monitor count to match the pre-restart count before checking every top work-area reservation.
- Portability: The config template renders the launcher path from `.chezmoi.homeDir`; Windows Script Host and `taskkill.exe` are standard Windows components.
- Chezmoi: Added and applied `stop-zebar.vbs`, updated the managed config and restart helper, and kept the change scoped to the GlazeWM management root.
- Verification: GlazeWM accepted the updated config; PowerShell parsing passed; a hidden launcher run replaced the GlazeWM and both Zebar PIDs, preserved the current 1-to-1 monitor count, and restored a 49px top reservation. Visual absence of a transient window requires user observation.

## 2026-09-01T13:59:28+08:00 - Remove VBScript launchers

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`, `cycle-workspace-window.js`, `restart-glazewm.ps1`, removed `*.vbs` launchers
- Summary: Replaced all GlazeWM WScript launchers with native `shell-exec --hide-window` commands so normal shutdown, window cycling, and full restart no longer depend on deprecated VBScript.
- Important records:
  - GlazeWM 3.10.1 implements `--hide-window` with `ShellExecuteExW` and `SW_HIDE`; PowerShell also keeps `-WindowStyle Hidden` as a second safeguard.
  - The notification-only `refresh-work-area.ps1` remains managed, but its unused VBS launcher was removed.
  - A scoped chezmoi destroy dry-run unexpectedly activated the configured Git auto-commit and auto-push behavior, publishing commit `851f42d`; no rollback was attempted because the commit also contained unrelated existing changes.
- Portability: Script paths continue to render from `.chezmoi.homeDir`; runtime commands require `node.exe`, `pwsh.exe`, and `taskkill.exe` on `PATH`, but no longer require Windows Script Host.
- Chezmoi: Updated and applied the existing config template, then removed the four obsolete VBS files from both source and target state.
- Verification: The rendered config has clean scoped status and diff; Node and PowerShell parsing passed; required executables resolve through `PATH`; source and target config use LF without mixed endings. GlazeWM was not running, so live config reload and visual window-hiding behavior were not tested.

## 2026-09-03T13:31:52+08:00 - Emphasize the focused window

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: Changed the focused-window border to bright amber and dimmed non-focused windows to 90% opacity.
- Important records:
  - Non-focused custom borders are disabled so the amber focused border has stronger contrast.
  - The focused window remains fully opaque; only non-focused managed windows receive transparency.
- Portability: The effects use GlazeWM configuration only; custom border colors require Windows 11.
- Chezmoi: Updated the existing managed `config.yaml.tmpl` source and applied the rendered target.
- Verification: GlazeWM 3.10.1 accepted `wm-reload-config`; the rendered values match the source; scoped chezmoi status is clean; the source template uses LF without mixed endings.

## 2026-09-03T13:44:25+08:00 - Reduce inactive-window transparency

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: Increased non-focused window opacity from 90% to 95% for a subtler dimming effect.
- Important records:
  - The bright amber focused-window border and all other visual settings remain unchanged.
- Portability: The effect uses GlazeWM configuration only and has no machine-specific paths.
- Chezmoi: Updated the existing managed `config.yaml.tmpl` source and applied the rendered target.
- Verification: GlazeWM 3.10.1 accepted `wm-reload-config`; the rendered opacity matches the source; scoped chezmoi status is clean; the source template uses LF without mixed endings.

## 2026-09-04T13:39:08+08:00 - Restore opaque inactive windows

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: Set non-focused windows to an explicit 100% opacity so screen sharing always shows fully opaque content.
- Important records:
  - The bright amber focused-window border and all other visual settings remain unchanged.
  - Disabling the effect did not clear opacity already applied to existing windows, so the effect remains enabled with a 100% value.
- Portability: The effect uses GlazeWM configuration only and has no machine-specific paths.
- Chezmoi: Updated the existing managed `config.yaml.tmpl` source and applied the rendered target.
- Verification: Scoped apply completed; GlazeWM 3.10.1 accepted `wm-reload-config` and `wm-redraw`; source and target values match; scoped chezmoi status is clean; manually edited source files use LF without mixed endings.

## 2026-09-06T18:19:56+08:00 - Restore window switcher focus

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: Updated the window-switcher rules to match the renamed `overline-TC` Zebar pack so GlazeWM manages and focuses the selector instead of ignoring it.
- Important records:
  - The rules still referenced the old `overline-custom` title, causing the selector to fall through to the generic Zebar ignore rule.
  - Other Zebar windows remain ignored.
- Portability: The match uses the managed pack name and contains no machine-specific path.
- Chezmoi: Updated the existing managed `config.yaml.tmpl` source and applied it to the current machine.
- Verification: GlazeWM 3.10.1 accepted `wm-reload-config`; a live selector query reported `hasFocus: true`, `state: floating`, and `displayState: shown`.

## 2026-09-17T10:30:50+08:00 - Retry the Zebar dock reservation

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `restart-glazewm.ps1`
- Summary: Split the restart readiness check into monitor presence and work-area reservation, and retry a Zebar-only restart up to three times when a monitor reports no top reservation.
- Important records:
  - Zebar 3.3.1 `create_app_bar` registers each widget's AppBar once with `uCallbackMessage: 0`, never answers `ABN_POSCHANGED`, and never confirms the reservation; its own source carries a TODO for this, blocked by tauri#11650.
  - Diagnosis showed Zebar logging `Successfully registered appbar with rect: RECT { left: 1923, top: -503, right: 3843, bottom: -463 }` while `GetMonitorInfoW` reported zero reservation on that monitor, so the API result cannot be trusted.
  - A standalone AppBar test on the same monitor reserved and released 40px in four call variants, which rules out Windows, the negative monitor origin, and GlazeWM.
  - The failure is a race that hits the last widget created, so it targets one monitor consistently; `restart.log` had already recorded it on 2026-09-11 and twice on 2026-09-17.
  - The previous helper only logged the failure, which is why repeated `Alt+Shift+W` presses never recovered the reservation.
  - Retries restart Zebar alone; GlazeWM keeps running and picks up the rebuilt work area on its own.
- Portability: The helper resolves `zebar` through `PATH` in the same way it already resolves `glazewm`, and derives the expected monitor count from live state instead of a fixed number.
- Chezmoi: Updated the existing managed `restart-glazewm.ps1` source and applied the rendered target.
- Verification: PowerShell AST parsing passed; scoped `chezmoi diff` matched the intended change; scoped apply completed and scoped `chezmoi status` is clean; source and target SHA256 match with LF-only line endings. A live `Alt+Shift+W` restart was not executed, so the retry path is not yet observed end to end.

## 2026-09-21T10:12:43+08:00 - Reseat the Zebar dock reservation in place

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `restart-glazewm.ps1`, removed `refresh-work-area.ps1`
- Summary: Replaced the ineffective Zebar-restart retry with a direct `ABM_SETPOS` reissue against Zebar's own bar windows, and made `Alt+Shift+W` attempt that cheap repair before falling back to a full restart.
- Important records:
  - The 2026-09-17 retry approach was observed failing end to end: `restart.log` recorded `Zebar did not reserve a top work area on every monitor after 3 retries` on 2026-09-21, and a manual Zebar restart reproduced a zero top reservation on the same monitor.
  - Live probing showed the shell still holds Zebar's `ABM_NEW` registration for the affected monitor: an external `ABM_SETPOS` with `RECT { 1923, -503, 3843, -463 }` returned success and restored 40px immediately, so only the reservation, not the registration, is lost.
  - Four standalone AppBar probes reserved and released 40px on the same monitor, including one that registered while the window still sat on the primary monitor. This rules out Windows, the negative monitor origin, the 3px horizontal offset, DPI scaling, and app-bar registration order.
  - The repair derives the reserved length from a healthy monitor's `reservation - bar height` margin and matches monitors by bar height, so mixed-DPI setups keep their own scaled values instead of borrowing pixel counts.
  - A monitor without a Zebar bar window fails the repair and falls through to the full restart, because that case needs Zebar itself rather than a reservation reissue.
  - `refresh-work-area.ps1` only asked GlazeWM to re-read an already wrong Windows work area, was bound to no shortcut, and its VBS launcher was removed on 2026-09-01, so it was deleted rather than kept.
  - `overline-TC/custom-src/main/App.tsx` still schedules up to three `wscript.exe //B refresh-work-area.vbs` calls per bar instance against that deleted launcher. Removing it needs a widget rebuild and is left for a separate change.
- Portability: The helper resolves `glazewm` and `zebar` through `PATH`, reads monitor geometry from live GlazeWM state, and enables Per-Monitor-V2 DPI awareness before reading any window or monitor rectangle.
- Chezmoi: Updated the managed `restart-glazewm.ps1` source and applied it; removed `refresh-work-area.ps1` from both source and target without invoking chezmoi commands that trigger the configured Git auto-commit and auto-push.
- Verification: PowerShell AST parsing passed; scoped `chezmoi diff` matched the intended change; scoped apply completed and scoped `chezmoi status` is clean; the source uses LF-only line endings. A healthy-state run exited 0 in 1.68s without changing the GlazeWM PID. A fault was then injected by collapsing the monitor's app-bar rect to zero height while keeping its registration, and a second run exited 0 in 2.12s, restored 40px on all three monitors, and left both GlazeWM and Zebar PIDs unchanged. The full-restart fallback path was not exercised.

## 2026-09-30T09:42:30+08:00 - Consolidate scripts into scripts/

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`, `scripts/`
- Summary: Moved every helper script into `scripts/`, merged the two manual diagnostic scripts into one, and added a short index.
- Important records:
  - `cycle-workspace-window.js`, `cycle-workspace-window.config.json`, and `restart-glazewm.ps1` moved unchanged; the script still resolves its config through `__dirname`.
  - `inspect-window.ps1` and `workspace-window-list.ps1` were merged into `scripts/window-tools.ps1` with an `inspect|list` command; behavior and output are unchanged. `workspace-window-list.ps1` was bound to no shortcut and is largely superseded by the Zebar window switcher.
  - `scripts/README.md` lists each script, its shortcut, and its purpose.
  - Zebar's `SleepHelper.exe` and `WindowIconHelper.exe` stay in `zebar/overline-TC/tools` because the built widget resolves them relative to its pack.
  - Files were moved in source and target in place; no chezmoi command that triggers Git auto-commit or auto-push was used, and nothing was committed.
- Portability: The three script paths in `config.yaml.tmpl` still render from `.chezmoi.homeDir`.
- Chezmoi: Updated the existing config template and applied it; moved managed scripts and added `scripts/window-tools.ps1` and `scripts/README.md` in source, then applied the `scripts` directory.
- Verification: PowerShell AST parsing passed for `window-tools.ps1` and `restart-glazewm.ps1`; `node --check` passed for the cycle script; GlazeWM accepted `wm-reload-config`; scoped `chezmoi status` is clean; edited source files use LF. The shortcuts and `window-tools.ps1` GUI were not exercised.
## 2026-09-30T09:58:00+08:00 - Remove workspace window picker

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `scripts/`
- Summary: Removed the WPF workspace window picker and restored the window-rule inspector as `scripts/inspect-window.ps1`, replacing the merged `scripts/window-tools.ps1`.
- Important records:
  - The picker was bound to `Alt+Shift+G` on 2026-08-17 (`b988f2d`). On 2026-08-18 (`c6467a8`) that shortcut opened the Zebar window switcher instead, so the picker had no entry point.
  - `inspect-window.ps1` keeps its original behavior and parameters.
  - Files were removed in source and target directly; no chezmoi command that triggers Git auto-commit or auto-push was used, and nothing was committed.
- Portability: The inspector only needs `glazewm` on `PATH`.
- Chezmoi: Added `scripts/inspect-window.ps1`, updated `scripts/README.md`, and removed `scripts/window-tools.ps1` from source and target.
- Verification: PowerShell AST parsing passed; scoped `chezmoi status` is clean; edited source files use LF. The inspector was not run.

## 2026-10-05T21:11:43+08:00 - Alt+Shift+W re-places windows covering Zebar

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `scripts/restart-glazewm.ps1`
- Summary: When every work area is already reserved, `Alt+Shift+W` now re-places maximized (`alt+z`) windows whose top edge covers Zebar instead of exiting silently. Every fast-path run writes one line to `%LOCALAPPDATA%/glazewm/restart.log`.
- Important records:
  - Root cause observed on 2026-10-05: all monitors reserved 40px, but Zen Browser maximized to the monitor top (`y=-503`) while Discord and Folo on the same monitor sat at the work area (`y=-471`). `wm-redraw` did not fix it.
  - The 2026-09-21 fast path exited with code 0 whenever reservations existed, so the hotkey had no visible effect in this case.
  - Detection: a `fullscreen --maximized` window whose real top is in the upper half of the reserved strip. Repair: `toggle-fullscreen --maximized` twice via `--id`.
- Portability: No new paths; uses `glazewm` on `PATH`.
- Chezmoi: Updated managed source and applied the target.
- Verification: Not run. The hotkey was not exercised.

## 2026-11-03T11:02:09+08:00 - FancyZones conflict triage and hygiene fixes

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml.tmpl`, `scripts/cycle-workspace-window.js`, `scripts/restart-glazewm.ps1`
- Summary: Disabled the no-op `other_windows.transparency` effect, stopped the cycle script from deleting a lock it does not own, and made the full-restart path log its success.
- Important records:
  - Root cause of the growing layout drift: PowerToys FancyZones was enabled with `appLastZone_moveWindows`, `displayOrWorkAreaChange_moveWindows` and `overrideSnapHotkeys` on, so it re-placed windows on every Zebar AppBar change and on app launch. The user disabled FancyZones in PowerToys on 2026-11-03; no GlazeWM change was needed for that.
  - `other_windows.transparency.enabled: true` with `100%` had no visual effect but made every unfocused window a layered window.
  - The cycle script's `finally` unlinked the lock file even when `acquireLock` had failed, deleting the lock held by a concurrent run.
  - Windows event log (14 days): ~20 `glazewm-watcher.exe` (combase.dll) and `zebar.exe` (ucrtbase.dll) APPCRASH entries per day, always at WM exit, same offsets every time. These are upstream shutdown crashes (glzr-io/glazewm#983), not caused by `restart-glazewm.ps1` (no full restart logged since 2026-09-21). Not actionable here.
  - PowerToys Grab And Move is enabled with Alt as modifier; Alt+drag moves tiled windows behind GlazeWM's back. Left for the user to decide.
- Portability: No new paths.
- Chezmoi: Updated managed source and applied the three targets.
- Verification: `node --check` and PowerShell AST parsing of the edited scripts; scoped `chezmoi status` clean; edited source files use LF. `wm-reload-config` was not run because GlazeWM is not running.

## 2026-12-20T02:46:03+08:00 - Alt+Shift+V pastes a clipboard image to OpenCode over SSH

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64 (authored remotely; runs on Windows)
- Scope: `scripts/paste-image-over-ssh.ps1`, `config.yaml.tmpl`
- Summary: `Alt+Shift+V` uploads the Windows clipboard image with `scp` to `root@76.13.195.120:/tmp/opencode/`, then pastes the remote path into the focused terminal with Ctrl+Shift+V and restores the image on the clipboard.
- Important records:
  - OpenCode in noctty -> ssh -> tmux reads the server clipboard, which has no display, so a Windows clipboard image cannot reach it through the terminal.
  - Requires key-based SSH login from Windows (`BatchMode=yes`). Each run logs to `%LOCALAPPDATA%/glazewm/paste-image.log`.
  - Ctrl+Shift+V is used because noctty's Ctrl+V is rebound to the psmux marker key.
- Portability: Target host is a literal in the binding; change `-Target` per machine if needed.
- Chezmoi: Added the script and updated the managed config template.
- Verification: PowerShell parser reports no errors. Not run on Windows.

## 2026-12-20T02:51:58+08:00 - Remove the Alt+Shift+V image paste binding

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64
- Scope: `config.yaml.tmpl`, `scripts/paste-image-over-ssh.ps1`
- Summary: Reverted the 2026-12-20 `Alt+Shift+V` binding. The script moved to `Documents/PowerShell/Scripts/` and runs as the `pimg` profile function.
- Portability: No change.
- Chezmoi: Removed the script from this scope and restored the config template.
- Verification: `config.yaml.tmpl` matches commit 75300b7.

## 2026-12-26T16:57:43+08:00 - Switch from Zebar to tczbar where installed

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: GlazeWM starts and stops tczbar, reserves 40px at the top, ignores tczbar windows, and runs `tczbar zoom` on `Alt+Z`. `Alt+Shift+G` and `Alt+Shift+W` are removed because they depend on Zebar.
- Important records:
  - The Zebar files and helper scripts stay in place so this change can be reverted.
  - Uninstalling tczbar and applying again restores the Zebar configuration.
- Portability: The template checks for the Scoop installation of tczbar. Machines without it keep the Zebar configuration.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: The rendered YAML parsed, and the output without tczbar was identical to the previous configuration. GlazeWM was not started with this configuration.

## 2026-12-26T17:53:25+08:00 - Use tczbar fullscreen and handle WinRust windows

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: `Alt+F` runs `tczbar fullscreen` where tczbar is installed. WinRust Settings opens floating and centered, and WinRust `topbar` windows are ignored.
- Important records:
  - WinRust 0.8.9 shrinks GlazeWM's own fullscreen windows and has no setting to turn this off.
  - `tczbar fullscreen` needs tczbar 0.1.1 or later.
  - WinRust Settings is only system-DPI aware and was misplaced when tiled in the leftmost column next to a monitor with another scale.
- Portability: Machines without tczbar keep `toggle-fullscreen`. The two WinRust rules apply to every machine and have no effect without WinRust.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: GlazeWM reloaded the configuration. The user confirmed `Alt+F` with the same code before release. The Settings window position was measured as correct after floating.

## 2026-12-28T22:10:59+08:00 - Float the WinRust photo viewer and standard dialogs

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: The WinRust photo viewer and standard Windows dialogs (class `#32770`) open floating and centered instead of tiled.
- Important records:
  - The photo viewer is only system-DPI aware, like WinRust Settings.
  - GlazeWM 3.10.1 floats only windows that cannot be resized. It does not check for an owner window, and window rules cannot match one, so resizable settings windows with their own class need a rule per application.
- Portability: The rules apply to every machine and have no effect when no window matches.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: The rendered rules were inspected. GlazeWM was not running, so the behavior is untested.

## 2026-12-29T01:32:13+08:00 - Reset floating size with Alt+Shift+Space and use tczbar 0.1.3 settings

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: `Alt+Shift+Space` now resizes and centers windows that are already floating. `Alt+Z` and `Alt+F` keep running tczbar, which uses GlazeWM's own behavior by default since 0.1.3.
- Important records:
  - GlazeWM 3.10.1 ignores the size and position of `set-floating` after a window has been placed manually, so the binding uses three commands.
  - The choice between GlazeWM and tczbar for `Alt+Z` and `Alt+F` is stored in `~/.config/tczbar/config.toml`, which chezmoi does not manage.
- Portability: The `Alt+Shift+Space` change applies to every machine. Machines without tczbar keep the native `Alt+Z` and `Alt+F` bindings.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: GlazeWM reloaded the configuration. The user approved the tczbar test build before release; no separate result was recorded for `Alt+Shift+Space`.

## 2026-12-30T09:59:43+08:00 - Remove Zebar

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config.yaml`, `scripts/`, `../zebar`
- Summary: Removed the Zebar branches and window rules from the GlazeWM configuration, together with `zebar-supervisor.cmd`, `restart-glazewm.ps1`, and the whole `~/.glzr/zebar` folder. tczbar is now the only status bar.
- Important records:
  - A running `zebar-supervisor.cmd` kept starting the original Zebar next to tczbar. What started that supervisor was not identified.
  - Zebar 3.3.1 was uninstalled from Scoop on this machine.
  - The removed files remain available in the Git history before this change.
- Portability: The configuration now requires tczbar on every machine. A machine without it has no status bar, and `Alt+Z` and `Alt+F` do nothing there. Applying does not delete Zebar files that another machine already has.
- Chezmoi: Updated `config.yaml.tmpl` and `scripts/README.md`; removed the Zebar source files.
- Verification: The rendered configuration differed only by the removed Zebar rules. GlazeWM accepted `wm-reload-config`, and no Zebar process was running afterwards. A sign-out or reboot was not tested.

## 2026-12-30T19:48:45+08:00 - Start window-selector with GlazeWM and remove duplicate shortcuts

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: GlazeWM starts window-selector together with tczbar when it is installed. Removed `Alt+U/I/O/P` (resize; use `Alt+R`) and `Alt+C` (cycle focus).
- Important records:
  - window-selector keeps running after GlazeWM exits, because it also works without GlazeWM.
  - Its hotkey `Alt+W` and direct switch are set in `%APPDATA%/window-selector/config.toml`, which chezmoi does not manage. Do not bind `alt+w` in GlazeWM.
- Portability: The startup command is rendered only where `%LOCALAPPDATA%/window-selector/window-selector.exe` exists. The removed shortcuts apply to every machine.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: GlazeWM reloaded the configuration and launched window-selector with the same command. The window-selector log shows that `Alt+W` was registered. The overlay and a full GlazeWM restart are untested.

## 2026-12-30T20:01:40+08:00 - Open the tczbar window switcher with Alt+Shift+G

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: `Alt+Shift+G` runs `tczbar switcher`, which lists the windows of the current workspace.
- Important records:
  - tczbar 0.1.3 does not know the `switcher` command. This machine runs an unreleased build; other machines need the next release.
- Portability: The binding applies to every machine and does nothing useful with tczbar 0.1.3 or older.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: Three simulated `Alt+Shift+G` presses each opened the switcher, and Esc closed it.

## 2026-12-31T00:59:43+08:00 - Restore Alt+C

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: `Alt+C` cycles focus between tiling, floating and fullscreen windows again.
- Important records:
  - The user uses this shortcut; its removal on 2026-12-30 was a mistake. `Alt+U/I/O/P` stay removed.
- Portability: The binding applies to every machine.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: The rendered diff was inspected and GlazeWM was told to reload. The key press itself is untested.

## 2026-12-31T01:03:03+08:00 - Leave resize mode with Alt+R

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config.yaml`
- Summary: Pressing `Alt+R` again leaves resize mode. `Esc` and `Enter` still work.
- Important records:
  - Same enter/leave pattern as `Alt+Shift+P` for passthrough mode.
- Portability: The binding applies to every machine.
- Chezmoi: Updated the already managed `config.yaml.tmpl`.
- Verification: Four simulated rounds entered and left the mode, confirmed by GlazeWM binding mode events. In an earlier run, rounds after the first produced no events; the cause is unknown.
