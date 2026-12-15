# tmux Chezmoi Changelog

## 2026-08-21T21:26:29+08:00 - Initialize management scope

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `.`
- Summary: Added a dedicated marker and changelog for tmux configuration.
- Important records:
  - The nearest ancestor marker owns future records; nested markers take precedence.
  - The home-level `.tmux.conf` symlink remains represented by this application scope.
- Portability: Marker metadata contains no host-specific paths; the machine name is audit metadata only.
- Chezmoi: Added and managed as `dot_chezmanga/CHANGELOG.md`.
- Verification: `chezmoi source-path` resolved the target, scoped apply created it, and scoped diff was empty.

## 2026-12-15 - Unify TPM path and hide tokyo-night window IDs

- Status: Completed
- Platform: linux
- Scope: `tmux.conf`, `run_once_install-tpm.sh.tmpl`
- Summary: TPM now lives in `~/.config/tmux/plugins/tpm`, next to the other plugins; set `@tokyo-night-tmux_window_id_style none`.
- Portability: `run_once_install-tpm.sh.tmpl` stays guarded by `.chezmoi.os != "windows"`; Windows uses psmux instead.

## 2026-12-15 - Use OSC 52 for clipboard

- Status: Completed
- Platform: linux
- Scope: `tmux.conf`
- Summary: Set `set-clipboard on` so tmux and inner programs copy to the local terminal clipboard through OSC 52; copy-mode `y` uses `copy-selection-and-cancel` instead of `xclip`, which has no X display over SSH.
- Follow-up: Set `allow-passthrough on`; OpenCode wraps OSC 52 in `\ePtmux;` inside tmux, which tmux drops by default.
