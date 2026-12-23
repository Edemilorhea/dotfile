# Neovim Chezmoi Changelog

## 2026-12-22T17:18:56+08:00 - Add an OpenCode floating terminal

- Status: Partial
- Machine: TC-TSENG
- Platform: windows
- Scope: `lua/plugins/ui.lua`
- Summary: Added `<leader>ao` to open or reuse an OpenCode terminal per Git worktree via Snacks.
- Important records:
  - OpenCode starts on demand. Hiding the terminal keeps the process alive.
  - Selection mentions remain disabled because the upstream plugin broadcasts them to connected clients.
- Portability: Uses the current file's Git worktree and resolves `opencode` from PATH.
- Chezmoi: Updated the managed source and applied the target.
- Verification: Scoped source-to-target status was clean after apply. Neovim runtime not tested.

## 2026-12-11T23:42:55+08:00 - Enable Go language support

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `lazyvim.json`
- Summary: Enabled the LazyVim `lang.go` extra, which adds the gopls LSP, the go/gomod/gosum/gowork treesitter parsers, and Go formatting and lint tools through Mason.
- Important records:
  - Go needs no project or solution loading; gopls finds the module root from the nearest `go.mod`.
  - Requires `go` on PATH; Mason installs gopls and the other tools on the next Neovim start.
- Portability: No machine-specific paths added.
- Chezmoi: Updated the managed source and applied the target.
- Verification: Scoped source-to-target status checked; Neovim runtime not tested.

## 2026-12-02T16:57:00+08:00 - Correct gi and gI descriptions

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/config/which-key-builtin.lua`
- Summary: Corrected the `gi` description to its built-in insert-position behavior and added `gI` for jumping to implementation.
- Important records:
  - Descriptions only; existing keymaps were not changed.
- Portability: No machine-specific paths or behavior added.
- Chezmoi: Updated the managed source and applied the target.
- Verification: Scoped source-to-target status checked; runtime behavior not tested.

## 2026-08-21T21:26:29+08:00 - Initialize management scope

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `.`
- Summary: Added a dedicated marker and changelog for Neovim configuration.
- Important records:
  - The nearest ancestor marker owns future records; nested markers take precedence.
  - Plugin caches and downloaded dependencies are not approved by this marker.
- Portability: Marker metadata contains no host-specific paths; the machine name is audit metadata only.
- Chezmoi: Added and managed as `dot_chezmanga/CHANGELOG.md`.
- Verification: `chezmoi source-path` resolved the target, scoped apply created it, and scoped diff was empty.

## 2026-08-24T15:11:30+08:00 - Require project dprint configuration

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/formatting.lua`
- Summary: Prevented Conform from running dprint without a project configuration so LSP formatting can handle those buffers instead.
- Important records:
  - Set `dprint.require_cwd = true`; projects with `dprint.json` continue to use dprint.
  - A scoped `chezmoi apply` was interrupted and did not update the target, so the verified source change was synchronized directly to the single runtime file.
- Portability: Uses Conform's project-root detection and contains no machine-specific path.
- Chezmoi: Updated the existing managed source and synchronized the corresponding target file.
- Verification: Isolated headless Neovim checks reported dprint unavailable with `Root directory not found` outside a configured project and available inside the Neovim project; the Lua file parsed successfully; source and target hashes matched; line endings were LF; scoped `chezmoi status` was empty.

## 2026-08-27T00:49:24+08:00 - Replace dashboard logo

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/ui-restructured.lua`
- Summary: Replaced the LazyVim Snacks dashboard header with a static ANSI Shadow rendering of `EDEMILORHEA`.
- Important records:
  - The customization overrides only `dashboard.preset.header`; existing dashboard keys and Explorer settings remain intact.
  - The generated banner is stored statically, so Neovim startup does not invoke Node.js or FIGlet.
- Portability: The header uses terminal block and box-drawing glyphs without machine-specific paths.
- Chezmoi: Updated the managed plugin configuration and applied only that target.
- Verification: Headless Neovim resolved the merged Snacks options and printed the complete six-line custom header without errors.

## 2026-08-28T01:23:05+08:00 - Manage persistence session override

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/persistence.lua`
- Summary: Added the persistence.nvim override to chezmoi so Neovim skips Git branch lookup when saving sessions on exit.
- Important records:
  - `branch = false` keeps one session per working directory instead of deriving a branch-specific session name.
  - The configured chezmoi add hook created commit `6e54095`, but its automatic push was rejected because the remote branch is ahead; no pull, rebase, or retry was performed.
- Portability: The override uses no machine-specific paths and applies across worktrees and supported operating systems.
- Chezmoi: Added the previously unmanaged runtime file as `dot_config/nvim/lua/plugins/persistence.lua`.
- Verification: `chezmoi source-path` resolved the target; scoped diff was empty; headless Neovim parsed the Lua file successfully; Git reported LF in the index and worktree.

## 2026-09-04T16:49:11+08:00 - Keep Telescope searches inside cwd

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/tools.lua`
- Summary: Changed common Telescope file and text searches to stay below Neovim's current working directory and enabled `Ctrl+V` clipboard paste in Telescope prompts.
- Important records:
  - LazyVim's later Telescope extra replaced the existing shortcuts with project-root searches, which could resolve to a parent backend Git repository.
  - The mappings now resolve `vim.uv.cwd()` when each picker opens, so workspace changes remain effective without changing LSP root detection.
- Portability: Uses Neovim APIs and the system clipboard register without machine-specific paths.
- Chezmoi: Updated the existing managed source and applied only the corresponding Neovim target.
- Verification: Headless Neovim loaded Telescope, confirmed the effective file and grep callbacks received the current working directory, and found the `Ctrl+V` insert mapping; Lua parsing and Git whitespace checks passed; source and target were synchronized with LF line endings.

## 2026-09-07T10:26:42+08:00 - Disable default ESLint diagnostics

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/config/lazy.lua`, `lua/config/keymaps.lua`, `lua/keymap/neovim.lua`, `lua/plugins/eslint.lua`, `lua/plugins/diagnostics.lua`, `lua/plugins/which-key.lua`
- Summary: Disabled automatic ESLint startup and removed inline diagnostic text and underlines while preserving diagnostic signs and Trouble workflows.
- Important records:
  - Imported only the ESLint and diagnostics overrides instead of the broader unused LSP override, avoiding unrelated LSP behavior changes.
  - `:EslintToggle` now uses `vim.lsp.enable()` directly without reloading the buffer or redundantly stopping clients.
  - Removed the tiny-inline-diagnostic plugin configuration and its obsolete `<leader>xm` mapping and which-key label.
- Portability: Uses LazyVim and Neovim APIs without machine-specific paths; ESLint diagnostics still require a project ESLint dependency and configuration.
- Chezmoi: Updated six existing managed source files and applied only their corresponding Neovim targets.
- Verification: Lua parsing passed for all six files; headless Neovim confirmed ESLint was off by default, toggled on and off successfully, and resolved diagnostics with virtual text, virtual lines, and underlines disabled while signs remained enabled; obsolete inline-diagnostic references were absent; Git whitespace checks passed; edited Lua files used LF line endings.

## 2026-09-07T10:42:34+08:00 - Focus line diagnostic popup

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/keymap/neovim.lua`, `lua/plugins/ui-restructured.lua`, `lua/plugins/which-key.lua`
- Summary: Changed `<leader>xx` to open diagnostics for the current line in a focused floating window so its text can be selected and copied.
- Important records:
  - The previous mapping opened a native diagnostic float without entering it; moving the source cursor triggered Neovim's default `CursorMoved` close event.
  - Disabled LazyVim's `<leader>xx` Trouble key in the plugin spec so loading Trouble cannot replace the custom float mapping; `<leader>xX` remains available for buffer diagnostics in Trouble.
- Portability: Uses only native Neovim diagnostic and window APIs without machine-specific paths.
- Chezmoi: Updated three existing managed source files and applied only their corresponding Neovim targets.
- Verification: A fresh headless Neovim session retained the custom callback after Trouble loaded, opened a real floating window, focused it, and kept it open after cursor movement inside the popup; Lua parsing, Git whitespace checks, and LF line-ending checks passed.

## 2026-09-07T11:03:30+08:00 - Style diagnostic popup

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/keymap/neovim.lua`
- Summary: Added a soft cyan rounded border and dark gray background to the focused current-line diagnostic popup so its boundaries are visually clear.
- Important records:
  - The change affects only `<leader>xx`; Trouble diagnostic splits retain their existing appearance.
- Portability: Uses Neovim's built-in floating-window and highlight APIs without machine-specific paths.
- Chezmoi: Updated the existing managed source and applied only its corresponding Neovim target.
- Verification: A fresh headless Neovim session retained the mapping after Trouble loaded and reported the expected window highlight mapping, `#9CCFD8` border, and `#2A2D34` background; Lua parsing, Git whitespace, and LF line-ending checks passed.

## 2026-09-07T11:10:17+08:00 - Enable ESLint only for configured projects

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/config/options.lua`, `lua/config/keymaps.lua`, `lua/plugins/eslint.lua`
- Summary: Enabled ESLint by default while allowing nvim-lspconfig to start its client only when the current project contains an ESLint configuration.
- Important records:
  - Reuses nvim-lspconfig's built-in detection for `.eslintrc*`, `eslint.config.*`, and `eslintConfig` in `package.json` instead of maintaining duplicate root logic.
  - `<leader>uE` and `:EslintToggle` remain global session controls; disabling waits for the LSP client's asynchronous shutdown.
- Portability: Relies on project-relative configuration discovery and contains no machine-specific paths.
- Chezmoi: Updated three existing managed source files and applied only their corresponding Neovim targets.
- Verification: Fresh headless sessions confirmed no ESLint client for a JavaScript buffer without configuration, automatic attachment for a buffer with `eslint.config.js`, and successful manual disable and re-enable after client shutdown; Lua parsing, Git whitespace, and LF line-ending checks passed.

## 2026-09-07T14:16:00+08:00 - Unify floating window styling

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/config/options.lua`, `lua/config/autocmds.lua`, `lua/keymap/neovim.lua`
- Summary: Added rounded borders and a dark gray background to standard floating windows, including LSP information popups and Snacks notifications, so popup content is visually distinct from the source buffer.
- Important records:
  - Set Neovim's global `winborder` default to `rounded` and reapplied the shared float highlights after every colorscheme change.
  - Snacks notifier uses dedicated highlight groups, so its message, history, and border groups now inherit the same shared float colors.
  - The focused `<leader>xx` diagnostic popup now uses the global style instead of maintaining duplicate private highlights.
- Portability: Uses Neovim 0.12 options and highlight APIs without machine-specific paths.
- Chezmoi: Updated three existing managed source files and applied only their corresponding Neovim targets.
- Verification: Headless Neovim confirmed rounded borders with `#2A2D34` backgrounds and `#9CCFD8` borders for a generic LSP-style float, the focused diagnostic popup, and Snacks notifier groups; the colors remained correct after switching colorschemes; Lua parsing, Git whitespace, and LF line-ending checks passed.

## 2026-09-07T14:44:02+08:00 - Add borders to Noice popups

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/config/autocmds.lua`, `lua/plugins/ui-restructured.lua`
- Summary: Added the shared rounded border and float colors to Noice LSP hover windows and other Noice popups that bypass Neovim's global floating-window defaults.
- Important records:
  - Noice's hover view explicitly used `border.style = "none"`, so the global `winborder` option could not affect the popup opened by `K`.
  - Enabled Noice's official `lsp_doc_border` preset and linked its popup, popup-menu, command-line, and confirmation highlight groups to the shared float style.
- Portability: Uses Noice's documented preset and Neovim highlight APIs without machine-specific paths.
- Chezmoi: Updated two existing managed source files and applied only their corresponding Neovim targets.
- Verification: A real `K` mapping with `lua_ls` attached opened a rounded floating window; merged Noice options resolved the hover border to `rounded`; Lua parsing and Git whitespace checks passed.

## 2026-09-09T09:58:17+08:00 - Add C# solution selection

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/config/csharp.lua`, `lua/plugins/csharp.lua`, `lua/config/lazy.lua`, `tests/csharp_solution_spec.lua`
- Summary: Added `:CSharpSolution` and `:CSharpStatus`, gated automatic OmniSharp startup on solution selection, and removed the task-only test file.
- Important records:
  - Selection is stored per Git worktree or nearest solution workspace under `stdpath("state")`; only `.sln` and `.slnf` candidates at the nearest solution boundary are offered.
  - Cancelling does not start or replace an active client; switching waits for the old client in the current selection root to stop before starting OmniSharp with `-s` and the selected absolute solution path.
  - Status reports the selection root and actual client initialization separately, and reports full analysis readiness as unknown because OmniSharp exposes no reliable readiness signal.
- Portability: Uses Neovim state storage and normalized discovered paths without hard-coded project or machine paths.
- Chezmoi: Added the C# configuration and plugin override, updated the explicit plugin import, removed the task-only test from source and runtime, and applied only this Neovim scope.
- Verification: One headless `loadfile` pass parsed the three Lua files successfully without loading the configuration or starting OmniSharp; no test suite or solution process was run.

## 2026-09-09T16:52:35+08:00 - Limit OmniSharp background diagnostics

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/config/csharp.lua`; companion user-level `~/.omnisharp/omnisharp.json`
- Summary: Disabled extra analyzer support, restricted diagnostics to open documents, and limited diagnostic workers to two to address sustained OmniSharp CPU usage.
- Important records:
  - Set both startup arguments and LSP settings in the solution controller so limits are available before project loading and remain consistent after initialization.
  - Added the existing user-level OmniSharp configuration to source state, removed obsolete VS Code Roslynator paths, and aligned its settings because the global JSON overrides command-line options.
  - Solution selection and project loading scope are unchanged; the global JSON also affects other OmniSharp clients for this user. The companion file is outside the Neovim marker's ownership scope.
  - Existing Neovim/OmniSharp processes require a restart; reduced CPU usage and navigation behavior have not yet been measured with the new settings.
- Portability: Uses portable OmniSharp options without machine-specific extension paths.
- Chezmoi: Updated the existing Neovim source, added `dot_omnisharp/omnisharp.json`, and applied only the two configuration targets and this changelog.
- Verification: Inspected the scoped deployment diff and applied the configuration successfully; no functional test or automatic process restart was performed.

## 2026-09-09T17:25:01+08:00 - Switch C# language service to Roslyn

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/plugins/csharp.lua`
- Summary: Replaced the active OmniSharp startup hook with roslyn.nvim and restricted Roslyn background compiler and analyzer diagnostics to open files.
- Important records:
  - Existing Roslyn registry settings were in an unimported plugin file; the active C# spec now adds the Crashdummyy Mason registry and ensures the `roslyn` package is installed.
  - Disabled OmniSharp and the separate nvim-lspconfig `roslyn_ls` startup path so roslyn.nvim owns C# startup. The old OmniSharp controller remains on disk but is no longer initialized.
  - Solution selection now uses `:Roslyn target`; the installed plugin supports `.sln`, `.slnx`, and `.slnf`. The old controller's persisted selection and commands are not used.
  - Installed roslyn.nvim and Mason's `roslyn` package version `5.12.0-1.26453.19`; downloaded dependencies remain runtime-only.
  - Neovim 0.12.5 meets the plugin's minimum 0.12 requirement. Existing Neovim sessions need restarting.
- Portability: Uses Mason's platform-specific packages and plugin-native discovery without hard-coded machine or project paths.
- Chezmoi: Updated the existing managed C# plugin source and applied its runtime target.
- Verification: Inspected deployment diff and the successful Mason installation receipt. No C# project was started, and navigation or CPU behavior has not been tested.

## 2026-09-11T15:09:44+08:00 - Restore diagnostic underlines

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/plugins/diagnostics.lua`
- Summary: Re-enabled diagnostic underlines so errors and warnings are marked at their source range, while inline message text stays hidden.
- Important records:
  - The 2026-09-07 change disabled `underline` together with `virtual_text` and `virtual_lines`, which left only the sign-column icon to indicate a problem and gave no in-line position.
  - Only `underline` was changed to `true`; `virtual_text` and `virtual_lines` remain `false` so the code layout does not shift.
  - The file header comment was corrected to match the new behavior.
  - Underline color comes from the colorscheme's `DiagnosticUnderline*` highlight groups and was not modified.
- Portability: Uses LazyVim and Neovim diagnostic options without machine-specific paths.
- Chezmoi: Updated the existing managed source and applied only the corresponding Neovim target.
- Verification: Headless Neovim reported `underline=true`, `virtual_text=false`, `virtual_lines=false`, and signs enabled, and a seeded error diagnostic produced one `DiagnosticUnderline` extmark plus one sign extmark; source and target are synchronized with LF line endings.

## 2026-09-18T23:39:13+08:00 - Capture cwd-scoped pickers, the explorer sidebar, and Vue support

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/config/lazy.lua`, `lua/config/options.lua`, `lua/plugins/tools.lua`, `lua/plugins/ui-restructured.lua`
- Summary: Brought four Neovim files that had drifted on this machine back into chezmoi and added the Vue language extra. Root-directory resolution is now the current working directory, Telescope keymaps are declared once, Snacks Explorer runs as a resizable sidebar with a main-window preview, and LazyVim's Vue extra is loaded.
- Important records:
  - `vim.g.root_spec = { "cwd" }` replaces LazyVim's default `{ "lsp", { ".git", "lua" }, "cwd" }`. Dashboard Find File, `\ff`, and `\e` previously escaped to a parent project root.
  - Because `root_spec` now settles the scope, `tools.lua` dropped its `config` function and the seven manual `vim.keymap.set` wrappers that forced `cwd` on each Telescope picker. Keymaps exist only in the `keys` table.
  - The Snacks Explorer contribution sets `preset = "sidebar"` with `preview = "main"`, binds `<C-Left>` / `<C-Right>` to resize by five columns and `=` to reset, clamps the width between 20 columns and `vim.o.columns - 20`, and restores the last width through `on_show`. The custom `<leader>e` / `<leader>E` maps were removed in favour of LazyVim's `\fe` and `\fE`.
  - `lazy.lua` gained `lazyvim.plugins.extras.lang.vue`. The chezmoi source had also dropped `{ import = "plugins.persistence" }`; that import is deliberately kept. `plugins/persistence.lua` only supplies `branch = false` to the persistence.nvim instance that LazyVim already declares in `lazyvim/plugins/util.lua`, so losing the import would not disable sessions, only re-enable the slow per-exit Git branch lookup that worktrees make pointless.
  - These four targets had been edited on this machine on 2026-09-16 and never re-added, while the chezmoi source still held 2026-09-04 to 2026-09-07 versions. The machine state was declared authoritative, so the source was updated from the target rather than the reverse.
- Portability: All four files use LazyVim, Snacks, and Telescope APIs with no machine-specific paths. The explorer width is a runtime value, not a stored path.
- Chezmoi: Re-added the four existing managed sources from their targets after editing `lazy.lua` in place; chezmoi's autocommit and autopush published each one.
- Verification: Scoped `chezmoi status` is clean for all four targets and every source file is LF-only. Neovim was not restarted, so the Vue extra, the explorer sidebar bindings, and the picker scope remain unverified at runtime.

## 2026-09-21T14:04:14+08:00 - Telescope path display for deep project trees

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/tools.lua`
- Summary: Made Telescope distinguish identically named files in deeply nested projects. Results now show the filename first with its directory chain after it, and the preview window is always available with a title that tracks the selected entry.
- Important records:
  - `path_display` changed from `{ "smart" }` to `{ filename_first = { reverse_directories = true } }`. The `smart` display collapsed the shared prefix into `..`, so files such as `SystemSettings/ApiConnectionQuery.cs` and `Impl/ApiConnectionQuery.cs` rendered almost identically. `reverse_directories` puts the closest parent directory first so width truncation keeps the most distinguishing segment.
  - `dynamic_preview_title = true` makes the preview border title show the selected file path.
  - `layout_config.preview_cutoff` changed from `120` to `0`. At 120 the preview was suppressed whenever the terminal was narrower than 120 columns, which also hid the dynamic title.
  - Telescope has no built-in footer for the selected entry; a prompt-border footer was considered and rejected because the border title is truncated to the prompt window width and solves nothing that the two settings above do not already cover.
  - Rebound horizontal results scrolling to `<C-h>` and `<C-l>` in both insert and normal mode. Telescope's defaults `<M-f>` and `<M-k>` are captured by GlazeWM on this machine and never reach Neovim.
  - `<C-l>` previously held `actions.complete_tag`, which was moved to `<C-y>`. That action only applies to pickers built on `prefilter_sorter` (`lsp_document_symbols`, `lsp_workspace_symbols`, `treesitter`, `diagnostics`) and raises `No tag pre-filtering set for this picker` elsewhere. Losing the key would not disable `:tag:` prefiltering itself, only the completion popup.
  - Every action mapping wraps `require("telescope.actions")` in a closure. The `opts` table is a literal evaluated when lazy.nvim reads the spec at startup, so a bare `require` there would force Telescope to load eagerly.
- Portability: Pure Telescope options with no machine-specific paths. The `<C-h>` / `<C-l>` choice is driven by a GlazeWM keybinding present on this machine but is harmless on hosts without it.
- Chezmoi: Updated the existing managed source and applied the scoped target.
- Verification: Scoped `chezmoi diff` showed only the intended hunks and scoped `chezmoi status` is clean; the source file is LF-only; `loadfile` on the applied target reported no syntax error. Neovim was not restarted, so the rendered picker layout and the new keymaps are unverified at runtime.
## 2026-09-21T14:37:24+08:00 - Rider-style C# semantic highlighting

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/config/autocmds.lua`
- Summary: Added a JetBrains Rider inspired highlight set for C# LSP semantic tokens. C# previously had no colour rules at all, and Roslyn's tokens suppressed the generic treesitter ones.
- Important records:
  - The existing JetBrains-style overrides in `lua/plugins/ui-restructured.lua` are bound to `tsx`, `typescript`, and `typescriptreact` apart from the generic `@keyword*` and `@comment` rules. No `.cs` rule existed anywhere in the configuration.
  - Roslyn negotiates the pure LSP token schema for non Visual Studio clients. Beyond the standard types it emits C# specific custom types such as `controlKeyword`, `field`, `constant`, `recordClass`, `recordStruct`, `delegate`, `extensionMethod`, `stringVerbatim`, `excludedCode`, `xmlDocComment*`, and `regex*`. Neither Neovim's default links nor rose-pine define those groups, so the spans fell back to `Normal`.
  - Token names were taken from `CustomLspSemanticTokenNames.cs` and `SemanticTokensSchema.cs` in dotnet/roslyn rather than guessed. A misspelled group fails silently with no visible difference.
  - Semantic token extmarks use priority 125 against treesitter's 100. Types that treesitter already renders well (`variable`, `parameter`, `property`, `namespace`, `string`, `number`, `operator`, `comment`, `punctuation`, `whitespace`, `text`) are cleared to an empty table so the theme and the existing `@keyword` and `@comment` overrides keep winning.
  - Palette reuses the existing TypeScript hexes for shared concepts (`#4EC9B0` types, `#39CC9B` methods) and adds Rider's field purple `#9876AA` and doc-comment green `#629755`. It is not Darcula: the user's established keyword colour is blue `#6C95EB`, so `controlKeyword` links to `@keyword` instead of Darcula orange.
  - Modifier groups carry style only and no colour, so they compose on top of the type mark: `deprecated` strikethrough and `reassignedVariable` underline, matching Rider.
  - Installed under a `ColorScheme` autocommand plus an immediate call, following the `set_indent_hl` and `set_float_hl` pattern already in this file, so the colours survive a colourscheme switch. The TypeScript overrides still live in rose-pine's `config` function and do not have that protection; left unchanged.
  - Only the `cs` filetype is covered. Razor buffers use the `razor` filetype and were not addressed.
- Portability: Plain Neovim highlight APIs and literal hex colours with no machine-specific paths.
- Chezmoi: Updated the existing managed source and applied the scoped target.
- Verification: `loadfile` reported no syntax error, and sourcing the file in a headless session resolved every representative group to the intended value (`@lsp.type.field.cs` 0x9876AA, `@lsp.type.class.cs` 0x4EC9B0, `@lsp.type.extensionMethod.cs` 0x39CC9B italic, `@lsp.type.xmlDocCommentText.cs` 0x629755, `@lsp.type.variable.cs` empty, `@lsp.mod.reassignedVariable.cs` underline). Scoped `chezmoi status` is clean and the file is LF-only. No C# solution was opened against a live Roslyn server, so the rendered result in a real buffer is unverified.

## 2026-09-21T14:51:24+08:00 - Centralize syntax overrides and cover Razor

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/config/autocmds.lua`, `lua/plugins/ui-restructured.lua`
- Summary: Closed the two items left open by the previous entry. The C# highlight set now also covers Razor buffers, and the generic plus TypeScript overrides moved out of rose-pine's config function into the same ColorScheme hook so they survive a colourscheme switch.
- Important records:
  - Roslyn also serves Razor. Razor buffers use the `razor` filetype, and Neovim appends the filetype to every semantic token highlight group, so the same rules had to be registered twice. `set_csharp_hl` was restructured to key the table by bare token name and loop over `{ "cs", "razor" }`.
  - The fifteen `nvim_set_hl` calls previously at the end of rose-pine's `config` function ran exactly once at startup. Any later `:colorscheme` reset them, including the tokyonight fallback path in that same function. They are now `set_lang_hl` in `autocmds.lua`, called through `set_syntax_hl` together with the C# rules from one `ColorScheme` autocommand plus an immediate call.
  - rose-pine's `config` now only applies the theme. Hex literals were normalized to uppercase during the move; the colour values themselves are unchanged.
  - Startup ordering is safe either way. If `autocmds.lua` loads before the colourscheme, the autocommand reapplies the overrides; if it loads after, the immediate call covers it. This matches the existing `set_indent_hl` and `set_float_hl` pattern in the same file.
- Portability: Plain Neovim highlight APIs and literal hex colours with no machine-specific paths.
- Chezmoi: Updated two existing managed sources and applied both scoped targets.
- Verification: `loadfile` reported no syntax error for either file. A headless session sourced `autocmds.lua` and confirmed `@keyword` #6C95EB, `@comment` #85BA59, `@tag.tsx` #4EC9B0, `@lsp.type.field.cs` #9876AA, `@lsp.type.field.razor` #9876AA, `@lsp.type.controlKeyword.razor` linked to `@keyword`, and `@lsp.type.variable.razor` empty; every value was identical after `:colorscheme desert`, which is the regression this change targets. Scoped `chezmoi status` is clean and both files are LF-only. No Razor or C# project was opened against a live Roslyn server, so the rendered result in a real buffer is unverified.

## 2026-09-24T11:05:25+08:00 - Restructure config and split the VSCode entry

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `init.lua`, `lazyvim.json`, `README.md`, `lua/core/`, `lua/vscode_mode/`, `lua/config/`, `lua/plugins/`
- Summary: Reorganized the whole config by responsibility and fixed the issues from the 2026-09-24 review. `init.lua` now only dispatches: VSCode Neovim loads `lua/vscode_mode/` with the shared `lua/core/` layer, and full Neovim loads LazyVim through `lua/config/lazy.lua`, which imports `core.plugins` and the whole `plugins` directory.
- Important records:
  - Shared layer: `core/options.lua`, `core/keymaps.lua` (habit mappings, now `x` mode instead of `v`), `core/plugins.lua` (surround, flash, mini.comment), `core/bootstrap.lua`. The LazyVim `vscode` extra was removed from `lazyvim.json`; `lang.vue` moved there from `config/lazy.lua`.
  - Bugs fixed: empty `grn`/`gnn`/`grc`/`grm` and insert `<C-Space>`/`<C-y>` maps removed; PowerShell shell options follow `:help shell-powershell` (`-NoProfile`, `shellpipe`, `noshelltemp`); global `FileType *` 4-space autocommand removed so ftplugins decide indent; Visual `<C-r>` and `p` fixed; `<leader>ih` captures its buffer; im-select falls back to the bundled `im-select-imm.exe`; `fileencodings` starts with `ucs-bom`.
  - Keymap ordering: `config.keymaps` is no longer required early from `init.lua`; the restart restore hook moved to `config/restart.lua` and is registered from `config/options.lua`. User maps now load after LazyVim defaults. Overrides of plugin `keys` use `{ lhs, false }` in the spec (bufferline `<S-h>`/`<S-l>`, grug-far `<leader>sr`, trouble `<leader>xx`).
  - LSP: `plugins/lsp.lua` now holds the diagnostics, inlay-hint-off, LSP-fold-off (ufo owns folds), and ESLint overrides. The previous unimported `lsp.lua` and `lsp-cache.lua` were deleted; its vtsls, marksman, lua_ls, and document_highlight settings were not carried over.
  - blink.cmp follows LazyVim's version and keymap (v1). `<Tab>` is LazyVim's snippet/Copilot chain; accept with `<CR>` or `<C-y>`.
  - Roslyn remembers the last solution per workspace in `stdpath("data")/roslyn-targets.json` through `choose_target`.
  - Markdown: `obsidian-nvim/obsidian.nvim` replaces `epwalsh/obsidian.nvim` with `legacy_commands = false`; TOC helpers moved to `config/markdown_toc.lua` and apply to all markdown buffers; peek.nvim removed.
  - Removed: neo-tree block, nvim-cmp stub, lazygit.nvim and the floaterm lazygit key (LazyVim `<leader>gg` remains), workspaces.nvim, dead `config/csharp.lua`. Diffview file history moved from `<leader>gh` to `<leader>gV`.
  - The removed target files were deleted manually because `chezmoi apply` does not remove them.
- Portability: Paths use `stdpath()` and `~`; Windows-only shell and im-select logic is guarded by `has("win32")`.
- Chezmoi: Updated, added, and removed managed sources under `dot_config/nvim`; applied the scoped target.
- Verification: Scoped `chezmoi status` is clean. Edited Lua files are LF-only. Neovim was not started, so syntax, plugin loading, and keymaps are unverified until `:Lazy sync` and a restart.
## 2026-09-24T11:35:29+08:00 - Limit reference highlight to Normal mode and drop stale docs

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/ui.lua`, `docs/`
- Summary: LSP reference highlighting (`Snacks.words`, LazyVim's `document_highlight`) stays enabled but only updates in Normal mode. Five docs that described the pre-restructure layout were deleted.
- Important records:
  - `opts.words.modes = { "n" }` replaces the default `{ "n", "i", "c" }`, so typing no longer sends `textDocument/documentHighlight` requests. `]]`/`[[` reference jumps are unchanged. The request is per document, so it already covers only the current buffer; no filter was added.
  - `modes` is assigned directly instead of through `vim.tbl_deep_extend`, which would merge list indexes and keep the default modes.
  - Deleted `docs/RESTRUCTURE_GUIDE.md`, `PLUGIN_COMPARISON.md`, `KEYMAPS.md`, `VTSLS-OPTIMIZATION.md`, and `CLEANUP-LSP.md` from source and target. Kept `docs/CHANGELOG.md` and `docs/PLUGIN_WISHLIST.md`.
- Portability: No paths or machine-specific values.
- Chezmoi: Updated one managed source, removed five managed sources, and deleted the matching target files manually.
- Verification: Scoped `chezmoi status` is clean and `ui.lua` is LF-only. Neovim was not started, so the mode restriction is unverified.
## 2026-09-24T11:57:20+08:00 - Align VSCode Neovim keys with Neovim

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/vscode_mode/keymaps.lua`, `lua/vscode_mode/init.lua`
- Summary: VSCode Neovim keys now follow the full Neovim config and call the matching VSCode commands.
- Important records:
  - Changed: `gi`→`gI` implementation, `<C-h/j/k/l>` now focus editor groups instead of moving the cursor, `\qq`→`\fg`/`\sg`/`\/`, `\xm`→`\tt`/`\ft`, `\xx` now shows the line diagnostic hover, Smart Select moved from `\xx` to `S`.
  - Added: `gD`, `gK`, `]]`/`[[`, `]d`/`[d`, `\ss`, `\sS`, `\ca`, `\cr`, `\cf`, `\xX`, `]b`/`[b`, `\bd`, `\bo`, `\bl`, `\br`, `\b.`, `\b,`, `\1`-`\9`, `\sv`/`\sh`/`\sx`, `\wm`, `\ff`, `\<Space>`, `\fb`, `\fr`, `\fw`, `\fn`, `\e`, `\sr`, `\tc`.
  - flash.nvim `S` is disabled only in the VSCode entry with `{ "S", false }` so the Smart Select mapping is not replaced when flash loads.
  - Command IDs were checked against the installed VSCode `workbench.desktop.main.js`; `openEditorAtIndex1`-`9` are built dynamically and were not matched literally.
- Portability: No paths.
- Chezmoi: Updated two managed sources and applied the scoped targets.
- Verification: Files are LF-only and scoped `chezmoi status` is clean. VSCode was not reloaded, so the mappings are unverified.
## 2026-09-24T16:24:23+08:00 - Add \sc and VSCode \cR

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/core/keymaps.lua`, `lua/plugins/ui.lua`, `lua/plugins/which-key.lua`, `lua/vscode_mode/keymaps.lua`
- Summary: `\sc` clears search highlight in Neovim and VSCode, matching Rider; `<Esc>` still clears it too. VSCode gained `\cR` rename file.
- Important records:
  - `\sc` replaces LazyVim's snacks Command History key, disabled with `{ "<leader>sc", false }` on snacks.nvim. Command History remains on `\:`.
  - VSCode `\cR` reveals the active file in the Explorer and then runs `renameFile`, because that command acts on the Explorer selection.
  - Level folding (`z1`-`z5`) is intentionally left different in each editor.
- Portability: No paths.
- Chezmoi: Updated managed sources and applied the scoped targets.
- Verification: Files are LF-only and scoped `chezmoi status` is clean. Neovim and VSCode were not reloaded.
## 2026-09-27T19:17:34+08:00 - Remove im-select

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/config/autocmds.lua`, `im-select-imm.exe`
- Summary: Removed the Windows `InsertLeave` im-select autocommand and the bundled `im-select-imm.exe`.
- Important records:
  - The autocommand posted `WM_INPUTLANGCHANGEREQUEST` (en-US) to the foreground window; Rio 0.5.26 with the Boshiamy TSF IME deadlocked in `DefWindowProcW` handling it.
  - The `.chezmoiignore` entry for `im-select-imm.exe` was removed with the binary.
- Portability: No paths.
- Chezmoi: Updated managed sources and the root `.chezmoiignore`, then applied the scoped targets.
- Verification: Files are LF-only, the binary is gone, and scoped `chezmoi status` is clean. Neovim was not reloaded.

## 2026-09-29T19:58:22+08:00 - Floaterm Esc exit and switch explorer to Neo-tree

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/tools.lua`, `lazyvim.json`, `lua/plugins/ui.lua`, `lua/plugins/which-key.lua`
- Summary: Added a Floaterm-only `<Esc><Esc>` terminal-mode exit and replaced Snacks Explorer with LazyVim's Neo-tree extra.
- Important records:
  - `<Esc><Esc>` maps to `<C-\><C-n>` buffer-locally through a `FileType floaterm` autocmd, so Yazi and Lazygit still receive Esc.
  - Enabling `editor.neo-tree` makes LazyVim skip the default `snacks_explorer` extra; `\e` `\E` `\fe` `\fE` now open Neo-tree, plus `\ge` and `\be`.
  - The Snacks Explorer sidebar width config was removed from `ui.lua`.
  - The target `lazyvim.json` had drifted with the `lang.tailwind` extra; the source now keeps it.
  - The unmanaged `lua/plugins/ui-restructured.lua` had a `neo-tree` spec with `enabled = false` and a Snacks Explorer config; both were removed there directly.
- Portability: No paths.
- Chezmoi: Updated managed sources, then applied the scoped targets.
- Verification: Scoped `chezmoi diff` is empty and edited files are LF-only. Neovim was not reloaded.
## 2026-09-29T20:37:29+08:00 - Ignore unknown CSS at-rules in cssls

- Platform: windows/x64
- Scope: `lua/plugins/cssls.lua`
- Summary: Added a cssls server config with `css.lint.unknownAtRules = "ignore"` so Tailwind `@apply`/`@tailwind` no longer raise diagnostics.
- Portability: No paths.
- Chezmoi: Added the managed source, then applied the scoped targets.
- Verification: Scoped `chezmoi diff` is empty. Neovim was not reloaded.

## 2026-09-30T00:46:08+08:00 - Merge ui-restructured.lua into ui.lua

- Platform: windows/x64
- Scope: `lua/plugins/ui.lua`, unmanaged `lua/plugins/ui-restructured.lua`
- Summary: Moved the bufferline Neo-tree offset (`File Explorer` label) into `ui.lua` and deleted the unmanaged duplicate `ui-restructured.lua`.
- Important records:
  - `ui-restructured.lua` was an older copy of `ui.lua`; its only unique setting was the bufferline offset. Its `cond = not vim.g.vscode` guards were inert because `init.lua` never loads `lua/plugins/` under VSCode.
- Portability: No paths.
- Chezmoi: Updated the managed source, then applied the scoped targets.
- Verification: Scoped `chezmoi diff` is empty. Neovim was not reloaded.

## 2026-09-30T01:10:37+08:00 - Insert-mode snippet list key

- Platform: windows/x64
- Scope: `lua/plugins/coding.lua`, unmanaged `docs/KEYMAPS.md`
- Summary: Added blink.cmp keymap `<C-x><C-s>` in Insert mode that opens the completion menu with only the `snippets` provider.
- Important records:
  - Native `<C-x><C-s>` is spelling suggestions; other `<C-x>` completion submodes are unaffected.
  - The unmanaged `lua/plugins/blink.lua` also sets a blink keymap table; lazy.nvim deep-merges both, so the new key is added alongside it.
- Portability: No paths.
- Chezmoi: Updated the managed source, then applied the scoped targets.
- Verification: Scoped `chezmoi diff` is empty. Neovim was not reloaded.

## 2026-09-30T01:13:18+08:00 - Remove stale blink.lua and unpin blink.cmp v0

- Platform: windows/x64
- Scope: `lazy-lock.json`, unmanaged `lua/plugins/blink.lua` and `lua/plugins/blink.bak`
- Summary: Deleted the unmanaged `blink.lua` (and dead `blink.bak`); updated blink.cmp from v0.14.2 to v1.10.2; `coding.lua` is now the only blink.cmp override.
- Important records:
  - `blink.lua` pinned `version = "v0.*"`, so blink.cmp stayed on v0.14.2 while LazyVim expects v1.
  - Its `<Tab> = select_and_accept` override made LazyVim skip its own `<Tab>` (snippet jump then Copilot accept), contradicting `coding.lua`.
  - All other settings (score offsets, preselect/auto_insert off, auto_brackets off, signature, documentation auto_show 200 ms, cmdline Left/Right) were already in `coding.lua` or LazyVim defaults. `use_nvim_cmp_as_default = true` was dropped (LazyVim uses false).
  - The source `lazy-lock.json` already differs from this machine's lock for many plugins; only the `blink.cmp` commit and the new `neo-tree.nvim` entry were changed in source. The target lock was not overwritten.
- Portability: No paths.
- Chezmoi: Updated the managed `lazy-lock.json` source by hand; the target was not applied.
- Verification: `Lazy! update blink.cmp` headless moved blink.cmp to v1.10.2; a headless load showed `keymap.preset = enter`, `<Tab>` and `<C-x><C-s>` present, no load warnings. Interactive completion was not tested.

## 2026-09-30T01:15:09+08:00 - Move snippet list key to Alt+s

- Platform: windows/x64
- Scope: `lua/plugins/coding.lua`, unmanaged `docs/KEYMAPS.md`
- Summary: Changed the Insert-mode snippet list key from `<C-x><C-s>` to `<M-s>`.
- Important records:
  - `timeoutlen` is 300 ms. When `<C-s>` came later, `<C-x>` fell into native CTRL-X mode, whose keys are not remapped, so `<C-s>` showed spelling suggestions.
  - `<M-s>` is unused in the Neovim config and `psmux.conf`.
- Portability: No paths.
- Chezmoi: Updated the managed source, then applied the scoped targets.
- Verification: Scoped `chezmoi diff` is empty. The key was not pressed interactively.

## 2026-09-30T01:17:49+08:00 - Snippet picker on \sy

- Platform: windows/x64
- Scope: `lua/plugins/coding.lua`, unmanaged `docs/KEYMAPS.md`
- Summary: Replaced the Insert-mode `<M-s>` blink key with a Normal-mode `<leader>sy` Snacks picker listing every snippet for the current filetype (prefix, description, body preview); Enter expands it at the cursor.
- Important records:
  - `<M-s>` conflicted with the user's search usage, and blink's snippet-only menu still required knowing the prefix.
  - The picker reads snippets through blink.cmp's snippet registry (friendly-snippets plus `stdpath('config')/snippets`) and resolves VSCode variables with `expand_vars` before `vim.snippet.expand`. The registry is an internal blink.cmp module.
- Portability: No paths.
- Chezmoi: Updated the managed source, then applied the scoped targets.
- Verification: Headless on a `.vue` buffer: 357 snippets found, `vbase-3-ts-setup` expanded to template/script setup ts/style scoped, and `\sy` was mapped. The picker UI was not opened interactively.

## 2026-09-30T01:22:30+08:00 - Restore Tab accepting the completion menu

- Platform: windows/x64
- Scope: `lua/plugins/coding.lua`
- Summary: `<Tab>` now runs `select_and_accept`, then LazyVim's snippet_forward/ai_nes/ai_accept, then fallback.
- Important records:
  - Deleting `blink.lua` removed its `<Tab> = select_and_accept`; LazyVim's default `<Tab>` never accepts the menu, so Tab inserted indentation while the menu was open.
  - Defining `<Tab>` makes LazyVim skip its own injection, so the snippet and AI steps are added explicitly through `LazyVim.cmp.map`.
- Portability: No paths.
- Chezmoi: Updated the managed source, then applied the scoped targets.
- Verification: Headless blink config showed `<Tab>` = select_and_accept, function, fallback. Not tested by typing.

## 2026-10-02T09:25:55+08:00 - Stop tracking lazy-lock.json

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: lazy-lock.json
- Summary: Removed lazy-lock.json from chezmoi source. lazy.nvim rewrites it on every :Lazy update, so each machine now keeps its own copy and picks its own plugin versions.
- Important records:
  - The local ~/.config/nvim/lazy-lock.json is untouched; chezmoi does not delete a target when its source is removed.
  - A new machine installs the newest plugin versions and generates its own lock file on first start.
  - Earlier versions stay in Git history (last tracked in commit ef2f8b).
- Portability: Each machine owns its lock file; no shared state.
- Chezmoi: Removed the source file with git rm. The target stays unmanaged.
- Verification: chezmoi status no longer lists the file.
## 2026-10-07T16:45:04+08:00 - Reduce C# editing and save latency

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/config/autocmds.lua`, `lua/plugins/ui.lua`, `lua/plugins/csharp.lua`
- Summary: C# buffers now save immediately and format asynchronously afterwards; Snacks `words` is disabled; roslyn.nvim stops Neovim-side file watching and no longer lists completion items from unimported namespaces.
- Important records:
  - LazyVim deletes `format_after_save` from conform opts, so `autocmds.lua` sets `vim.b.autoformat = false` for `cs` and adds its own `BufWritePost` that calls `conform.format({ async = true, lsp_format = "fallback" })` and writes the buffer back with a `user_formatting` guard. Conform discards the result on concurrent modification, so typing during formatting is safe.
  - Measured on a 2073-line C# file: dprint -> csharpier took 1.6-4.1 s per save (synchronous, LazyVim timeout 3 s); Snacks `words` accounted for ~75% of per-`j` cost (2.23 ms -> 0.55 ms).
  - `filewatching = "off"` and `csharp|completion` keys verified against roslyn.nvim `config.lua` and `README.md`.
  - Rejected: rainbow-delimiters size gating (already incremental, ~1 ms/key), `fsync=false` (5 ms), dprint cache tweaks (stdin path bypasses cache), `dotnet_analyzer_diagnostics_scope = "none"` (user needs CA/IDE/naming diagnostics).
- Portability: No machine-specific paths; all changes are plugin options and buffer-local autocmds.
- Chezmoi: Updated existing managed files; applied with scoped `chezmoi apply`.
- Verification: Scoped `chezmoi status` empty after apply. Runtime behavior (save latency, cursor feel, semantic tokens / blink impact) not yet observed in a live session; user to test.
## 2026-11-04T15:32:16+08:00 - Notify when Roslyn fails to load projects

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/csharp.lua`
- Summary: roslyn now shows one ERROR notification after project initialization when any csproj failed to load, with the failed project count and the distinct reasons (e.g. "A compatible .NET SDK was not found").
- Important records:
  - Roslyn reports load failures only through `window/logMessage` (type Error, "Error while loading <csproj>"); Neovim's default handler only writes them to lsp.log, so failures were silent.
  - Custom `window/logMessage` and `workspace/projectInitializationComplete` handlers are set via `vim.lsp.config("roslyn", { handlers = ... })`; both still call the original handlers (Neovim default / `roslyn.lsp.handlers`).
  - Trigger case: `src/global.json` required SDK 10.0.401 with `rollForward: latestFeature` while only 10.0.202 was installed.
- Portability: No machine-specific paths.
- Chezmoi: Updated existing managed file; applied with scoped `chezmoi apply`.
- Verification: File loads without Lua syntax errors (`nvim --headless --clean` loadfile). Notification not yet observed in a live session.
## 2026-11-06T17:22:27+08:00 - Diffview close key, inline git blame, gitsigns which-key group

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/git.lua`, `lua/plugins/which-key.lua`
- Summary: `<leader>gq` closes Diffview. gitsigns shows the cursor line's blame at end of line by default; `<leader>ght` toggles it. which-key now labels the `<leader>gh` group "Hunk / Blame" with Chinese descriptions for LazyVim's gitsigns keys.
- Important records:
  - `<leader>gq` and `<leader>ght` were verified unused in LazyVim core and the enabled config.
  - gitsigns cannot render blame on the line below; `eol` is used. Full blame popup stays on LazyVim's `<leader>ghb`.
- Portability: No machine-specific paths.
- Chezmoi: Updated existing managed files; source synced from target (diff was only this change).
- Verification: Not run; user to test in a live session.
## 2026-11-06T17:45:00+08:00 - Chinese which-key descriptions for all keys; split non-leader spec

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/which-key.lua`, `lua/config/which-key-builtin.lua` (new)
- Summary: Every key with an English description now has a Chinese which-key label (LazyVim tabs/buffer/UI/search/Git/GitHub/translator, yanky, surround, mini.ai, mini.pairs, marks, Ctrl/Alt keys). Non-leader labels moved to `config/which-key-builtin.lua`; `plugins/which-key.lua` keeps leader labels and merges the builtin file before dedupe. No keymaps changed.
- Important records:
  - Missing labels were found by dumping `nvim_get_keymap` for n/x/o/i/t in a headless session and diffing against the spec.
  - `<leader>gb` relabelled "目前行的 commit 歷史" to distinguish it from `<leader>ghb` (gitsigns blame popup).
- Portability: No machine-specific paths.
- Chezmoi: `which-key-builtin.lua` added; `which-key.lua` updated.
- Verification: Headless load OK (builtin spec 248 entries). Display not yet observed in a live session.

## 2026-11-18T13:59:30+08:00 - which-key 繁中 i18n 翻譯層

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/which-key.lua`, `lua/config/which-key-i18n/zh_TW.lua`
- Summary: which-key 顯示時把英文 desc 換成繁體中文，涵蓋 which-key 內建（運算子、移動、文字物件、z、g、[ ]、視窗）、LazyVim mini.ai 文字物件、LazyVim 與外掛的英文說明。
- Important records:
  - 英文原文不改；翻譯經 which-key `opts.replace.desc` 在顯示時查表，查不到就顯示原文。
  - which-key 以 `tbl_deep_extend` 依索引合併清單，因此 `replace.desc` 連同預設規則一起寫；翻譯函式放在頭尾，分別比對原文與去除 `<Plug>`、`+` 後的文字。
  - 翻譯表的 key 由 headless Neovim 列出實際載入的英文 desc 產生。
- Portability: 無機器路徑。
- Chezmoi: 更新 `which-key.lua`，新增 `which-key-i18n/zh_TW.lua`。
- Verification: headless 呼叫 `require('which-key.view').replace('desc', ...)`，`Create fold`、`Around textobject`、`<Plug>(MatchitOperationBackward)`、`:next`、`Toggle Wrap` 都輸出中文；未列入的字串維持原文。

## 2026-11-18T15:48:21+08:00 - Color TS/TSX local variables

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/config/highlights.lua`
- Summary: TS/TSX 一般變數改為 rose-pine rose 色 `#EA9A97`，避免與 JSX 文字同為白色。
- Important records:
  - rose-pine 的 `@variable` 與 `Normal` 同色，`@lsp.type.variable` 未設色，所以一般變數看起來和文字一樣。
  - 只覆寫 `@variable.tsx` 與 `@variable.typescript`；元件名稱由 `@tag.tsx` 覆蓋，props 仍是 LSP `parameter` 紫色。
- Portability: 無機器路徑。
- Chezmoi: 更新 `highlights.lua`。
- Verification: headless Neovim 以 `vim.inspect_pos` 檢查 TSX 變數的 highlight group。

## 2026-11-23T14:16:10+08:00 - Swallow the noctty paste marker key

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/config/keymaps.lua`
- Summary: `<M-C-F12>` 在 n/i/c/x/o/t 模式對應到 `<Nop>`。用 Ctrl+V 在 `/` 搜尋列貼上時，不再插入字面的 `<M-C-F12>`。
- Important records:
  - noctty 的 `ctrl+v` 先送 Ctrl+Alt+F12 標記鍵（`csi:24;7~`），再貼上剪貼簿（`~/.config/noctty/config.ghostty`）。psmux 的 root `C-M-F12` binding 只服務 OpenCode 圖片貼上，但這個標記鍵仍會進到 nvim pane。
  - 修在 nvim 端，不動 noctty 和 psmux，避免影響 OpenCode 的圖片貼上。psmux 為什麼沒有攔下這個鍵，目前只是推測（可能是 paste-detection），尚未以 input log 證實。
- Portability: 無機器路徑；在不送這個鍵的終端機上也不會造成影響。
- Chezmoi: 更新 `keymaps.lua`。
- Verification: headless Neovim 觸發 VeryLazy 後，`maparg('<M-C-F12>', 'c'/'i')` 回傳 `<Nop>`，`<C-v>` 在 c 模式仍是 `<C-R>+`。尚未在 noctty + psmux 裡實際按鍵測試。

## 2026-11-30T21:21:09+08:00 - Widen picker preview and scroll it horizontally

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: `lua/plugins/ui.lua`
- Summary: Snacks picker preview uses `sidescrolloff=999` so the cursor column stays centred in deeply nested code, and the preview width grows from 0.5 to 0.62.
- Important records:
  - The change was made in the runtime file first and captured with a scoped `chezmoi re-add`.
- Portability: No machine-specific paths.
- Chezmoi: Updated the existing managed source.
- Verification: Scoped `chezmoi status` was empty after re-add; behaviour not re-tested.

## 2026-12-01T01:10:20+08:00 - Pin blink.cmp to v1 in user spec

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `lua/plugins/coding.lua`
- Summary: The blink.cmp spec now sets `version = "1.*"` so a fresh machine installs v1 instead of the main branch.
- Important records:
  - blink.cmp main is now v2, which requires `saghen/blink.lib`. This machine had cloned main (`d4318ec`) on first install despite LazyVim's `version = "*"`, causing `module 'blink.lib' not found` on CmdlineEnter.
  - `lazy-lock.json` is not managed (commit `eb09954`), so the spec is the only cross-machine pin. v2 migration was deferred by the user.
  - This machine was moved back with `Lazy! update blink.cmp`.
- Portability: No machine-specific paths.
- Chezmoi: Updated the existing managed source.
- Verification: After the update, blink.cmp is at `v1.10.2` and the lock entry is `78336bc`. Interactive completion not tested.

## 2026-12-15T22:05:25+08:00 - Paste the local clipboard over SSH inside tmux

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `lua/core/options.lua`
- Summary: When `SSH_TTY` and `TMUX` are set, `vim.g.clipboard` copies with OSC 52 and pastes by running `tmux refresh-client -l` and then reading `tmux save-buffer -`.
- Important records:
  - tmux answers OSC 52 read requests itself with its own buffer, so the request never reached the outer terminal.
  - `refresh-client -l` is asynchronous; paste waits up to 500 ms for the buffer to change. An identical clipboard content also ends at the timeout.
  - Needs tmux 3.2+ on the remote and `clipboard-read = allow` in noctty.
- Portability: Only activates in SSH + tmux sessions; local Windows behavior is unchanged.
- Chezmoi: Updated the existing managed source and applied the target.
- Verification: Not verified by the agent on a remote host.
## 2026-12-15T17:31:19+08:00 - Pad blank lines before dprint for JS/TS

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lua/plugins/formatting.lua`
- Summary: JS/TS/JSX/TSX 現在先跑 conform formatter `pad_blank_lines`，再跑 dprint。前者補 dprint 不會產生的空行：頂層 statement 之間（相鄰 import 除外），以及有任一成員跨多行的物件字面量的成員之間。
- Important records:
  - 腳本是 `~/.config/opencode/scripts/pad-blank-lines.mjs`，與 OpenCode 的 `pad-dprint` formatter 共用，由 chezmoi 管理（`dot_config/opencode/scripts/`）。
  - 條件和 dprint 相同：`cwd` 往上找 dprint 設定，`require_cwd = true`。沒有 dprint 收尾的專案不只補空行。
  - 腳本從檔案目錄往上解析專案的 `typescript`；找不到就不改檔。
- Portability: 腳本路徑用 `vim.fn.expand("~/...")`，沒有寫死機器路徑。
- Chezmoi: 更新 `formatting.lua` 並套用。
- Verification: `loadfile` 解析成功；source 和 target hash 一致。腳本 self-test 和實際檔案測試在 OpenCode 那邊做過。沒有在 live Neovim 裡實際存檔。