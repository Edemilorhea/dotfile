# Config Root Chezmoi Changelog

## 2026-08-21T21:26:29+08:00 - Initialize root management scope

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: root-level files and shared structure only
- Summary: Added a fallback marker for root-level `.config` files such as `starship.toml`.
- Important records:
  - Child applications use their own nested markers and changelogs.
  - This changelog must not duplicate records owned by a nearer child marker.
- Portability: Marker metadata contains no host-specific paths; the machine name is audit metadata only.
- Chezmoi: Added and managed as `dot_chezmanga/CHANGELOG.md`.
- Verification: `chezmoi source-path` resolved the target, scoped apply created it, and scoped diff was empty.

## 2026-12-22T01:29:15+08:00 - Retire unused terminal and multiplexer configs

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `alacritty/`, `rio/`, `wezterm/`, `tabby/`, `zellij/`, `tuios/` (each with its own marker), plus `AppData/Local/tuios`, `.chezmoiignore.tmpl`, `run_once_before_windows_config_junctions.ps1.tmpl`, `run_onchange_after_set-rio-config-home.ps1.tmpl`
- Summary: Removed the six configs from main after the programs were uninstalled; noctty and psmux remain the terminal and multiplexer.
- Important records:
  - The full configs and their child changelogs are preserved on branch `backup/removed-terminal-configs` (pushed to origin). Restore with `git checkout backup/removed-terminal-configs -- dot_config/<name>`.
  - Logged here because the child markers were removed with their directories.
  - Deployed targets under `~/.config/`, the `%APPDATA%` junctions, and `RIO_CONFIG_HOME` were left on this machine; chezmoi no longer manages them.
- Portability: No new paths; removed Windows-only ignore rules and junction calls.
- Chezmoi: Forgotten from source state; deployed targets untouched.
- Verification: `chezmoi managed` no longer lists the six paths.
