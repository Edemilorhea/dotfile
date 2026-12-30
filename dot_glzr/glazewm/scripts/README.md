# GlazeWM scripts

Helper scripts for `../config.yaml`. Paths in the config are rendered from
`config.yaml.tmpl` and point at this folder.

| Script | Used by | Purpose |
|---|---|---|
| `cycle-workspace-window.js` | `Alt+[` / `Alt+]` | Focus the previous or next window in the focused workspace. |
| `cycle-workspace-window.config.json` | `cycle-workspace-window.js` | `scope` (`same-state` or `workspace`) and `minimizedPolicy` (`exclude`, `fullscreen-only`, or `include`). |
| `inspect-window.ps1` | Manual | Print the focused window's properties and a `window_rules` snippet. |

Run the manual tool from PowerShell, then focus the target window within the delay:

```powershell
pwsh -NoProfile -File ~/.glzr/glazewm/scripts/inspect-window.ps1 -DelaySeconds 3
```
