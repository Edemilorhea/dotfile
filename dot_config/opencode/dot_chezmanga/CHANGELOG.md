# OpenCode Chezmoi Changelog

## 2026-12-30T14:46:57+08:00 - Keep URLs separate from Chinese text

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl`
- Summary: The URL rule now requires a bare URL to stand on its own line or be followed by a half-width space, so the terminal does not link the Chinese text after it.
- Important records:
  - Replaces the earlier advice to write URLs in `「」`, because the closing `」` can also join the link.
- Portability: No paths or machine values.
- Chezmoi: Edited one existing managed source and applied only that target.
- Verification: Not run; rule text only. Scoped `chezmoi status` checked after apply.

## 2026-12-22T12:01:55+08:00 - Reference OmniRoute role models

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64
- Scope: `opencode.json` (`model`, `agents`, `providers.omniroute.models`)
- Summary: Added the role models `ultra-thinking`, `thinking`, `implementation`, `search`, and `chat`. The default model, `plan`, and `general` use `thinking`; `explore` uses `implementation`. Switching vendors now happens in the OmniRoute combos.
- Important records:
  - Each role combo references another combo (`combo-ref`). The vendor model entries stay for older sessions.
  - Every machine's OmniRoute needs the five role combos before this config is applied there.
  - Fable and Astra are now each other's fallback, so their display names changed.
- Portability: No paths or machine values.
- Chezmoi: Edited one existing managed source and applied only that target.
- Verification: All five role combos returned HTTP 200 with the expected primary model.

## 2026-12-22T11:31:56+08:00 - Sync OmniRoute model display names

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64
- Scope: `opencode.json` (`providers.omniroute.models`)
- Summary: Display names now match the OmniRoute combos: Claude Opus 5.6, Sonnet 5.6, Fable 5.2, GPT-6.3 Astra, and Gemini 4 Hydrogen (fallback Gemini 4 Neon).
- Important records:
  - Only `name` values changed. Model keys and `modelID` values already matched the combo names.
  - The OmniRoute combos were updated through its API and are not chezmoi-managed.
- Portability: No paths or machine values.
- Chezmoi: Edited one existing managed source and applied only that target.
- Verification: Scoped `chezmoi diff` showed only the five name changes before apply.

## 2026-12-21T01:05:26+08:00 - Add local_* to project .gitignore

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl`
- Summary: Working style gains a rule: files and folders starting with `local_` in a project are the user's private material, and the agent makes sure the project's `.gitignore` contains `local_*`.
- Important records:
  - Replaces the 2026-12-19 global gitignore rule (`~/.config/git/ignore`), which misread the request and was reverted.
- Portability: No paths or machine values.
- Chezmoi: Edited one existing managed source and applied only that target.
- Verification: Not run; rule text only. Scoped `chezmoi status` checked after apply.

## 2026-12-20T12:40:00+08:00 - Writing and layout rules by situation

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl`
- Summary: Communication skills gains a "Writing and layout by situation" section. Daily replies follow built-in layout rules; Plane cards and docs use `baoyu-format-markdown` structure principles and `tw-writing`; long articles add `editorial-skills`; web, PDF, and book layout use `ochrelle-editorial-design` and `typography`. Language is detected from content. Traditional Chinese text saved to a file or Plane card passes through the `zhtw` MCP first.
- Important records:
  - Cause: the owner found replies and Plane cards hard to read because content was packed into long blocks.
  - `tw-writing`, `baoyu-format-markdown`, `typography`, and the `zhtw` MCP are global assets in opencode-assets. `editorial-skills` and `ochrelle-editorial-design` are project-scope assets in the `editorial` profile.
- Portability: No paths or machine values.
- Chezmoi: Edited one existing managed source and applied only that target.
- Verification: Not run; rule text only. Scoped `chezmoi status` checked after apply.

## 2026-12-20T10:58:49+08:00 - Explain the decision before calling question

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl`
- Summary: Working style gains three rules. Before calling `question`, the agent explains what is undecided, why it blocks, what each option leads to, and its recommendation. Each option description must stand alone in the dialog. When the user cannot reasonably judge the options, the agent decides with a stated reason instead of asking.
- Important records:
  - Cause: the owner received `question` dialogs with short options and no prior context, and could not tell which to pick. Existing rules required using `question` but never required explaining first.
- Portability: No paths or machine values.
- Chezmoi: Edited one existing managed source and applied only that target.
- Verification: Not run; rule text only. Scoped `chezmoi status` checked after apply.

## 2026-12-19 - Route Plane writes between sideproject and plane

- Status: Completed
- Machine: linux (root)
- Platform: Linux x64
- Scope: `AGENTS.md.tmpl`
- Summary: Tool selection gains one rule: ideas and unstarted side projects go to the global `sideproject` Plane MCP; the current project's work items go to `plane`. Pairs with opencode-assets 71e78f3, which renamed the global Plane MCP key from `plane` to `sideproject` and added `plane-sideproject-off`.
## 2026-12-19T11:14:13+08:00 - Correct and regroup the global AGENTS.md rules

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl`, `docs/tool-command-lifecycle.md`
- Summary: Fixed rules that no longer matched OpenCode V2 (v2.6.4) and merged rules that were stated several times. Agent IDs are now the frontmatter `name:` (`Implementer`, not `selfmade/subagents/Implementer`). One Precedence section replaces four separate precedence clauses and adds user-invoked commands. Safety states that the approval rule does not replace confirmation of destructive operations. Scope And Verification is split into Scope, Verification, and Delegation and reading. The Jev section gains the scoring threshold, a 3-call budget, and a fallback for a skill that does not load. The lifecycle doc keeps only the checks for uncertain commands and the tool-specific sections.
- Important records:
  - Agent ID evidence: https://opencode.ai/docs/agents/ and `opencode api get /api/agent`, which lists no `selfmade/...` ID. The `subagent` tool rejected `selfmade/subagents/Implementer` as an unknown agent on 2026-12-18.
  - The Jev threshold and budget were copied from `Implementer.md` in opencode-assets. That repository's 2026-12-16 changelog says they live in this file, but `origin/main` had no such text. Another machine may hold an unpushed version; expect a merge conflict in the Jev section.
  - "Restart OpenCode after changing its configuration" was replaced: V2 reloads configuration, agents, commands, skills, and `AGENTS.md` live. A new environment variable still needs a restart of the process that runs the server.
  - Removed `scripts/` from the config root list and the "one home per kind" rule; the directory does not exist.
  - Not changed by the owner's decision: a project `AGENTS.md` may still override every section except Safety, including the Lifecycle Gate.
  - The matching command and agent files changed in opencode-assets commit `7847ddb`.
- Portability: No paths or machine values. The environment-variable rule does not name the process manager, which differs per machine.
- Chezmoi: Edited two existing managed sources and applied only those two targets.
- Verification: Both targets are byte-identical to their sources and LF-only. The running session received the new `AGENTS.md` without a restart. `jev_review` scored the file three times: baseline 4.7 to 6.9 (mean 5.25 over 12 dimensions), final 7.1 to 7.8 (mean 7.45 over 11 dimensions, confidence 0.49 to 0.61). The final call did not score cognitive complexity (6.9 in the second call). No command or agent was run to test the rules.

## 2026-12-09T12:55:00+08:00 - Add Grok omniroute model

- Status: Completed
- Machine: TC
- Platform: Windows x64
- Scope: `opencode.json` (`providers.omniroute.models`)
- Summary: Added `omniroute/grok` for the new OmniRoute combo `Grok` (`gc/grok-4.7` -> `antigravity/gemini-4-hydrogen-sonar` -> `codex/gpt-6.2-sol`, priority), intended for general Q&A.
- Important records:
  - Grok goes through the Grok Build OAuth provider (`grok-cli`). `grok-web` cookie validation is blocked by Cloudflare on the VPS datacenter IP.
  - Context 500000 is the `/v1/models` value for `gc/grok-4.7`; OmniRoute reports no output limit, so 65536 is a conservative value.
  - The combo lives in the OmniRoute DB on the VPS, not in chezmoi.
- Portability: No paths or machine values.
- Chezmoi: Edited existing modify template.
- Verification: One live request through combo `Grok` answered from `grok-4.7`.
## 2026-12-17T11:00:00+08:00 - Add Gemini Neon omniroute model

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `opencode.json` (`providers.omniroute.models`)
- Summary: Added `omniroute/gemini-neon` for the new OmniRoute combo `Gemini Neon` (`agy/gemini-4-neon-medium` -> `agy/claude-sonnet-5-5-high`).
- Important records:
  - The combo name contains a space, so `modelID` is `Gemini Neon` exactly.
  - Context 1000000 follows the combo's `computed_context_length`; output 65536 and variants up to `high` follow `gemini-hydrogen`.
- Portability: No paths or machine values.
- Chezmoi: Edited existing modify template.
- Verification: Applied; `opencode.json` contains the entry. A direct `/v1/chat/completions` call with model `Gemini Neon` returned 200 routed to `gemini-4-neon-medium` (content empty at `max_tokens: 20`, likely spent on reasoning). Not yet tested inside OpenCode.

## 2026-12-16T11:05:00+08:00 - Jev judgment MCP rules

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: AGENTS.md.tmpl ("Code quality review with Jev")
- Summary: Code scoring uses only `jev-review_jev_review`, not the `jev_review` of the new `jev-judge` MCP. Decision discussions may call `jev-judge` (`jev_decide`, `jev_rerank`, `jev_noul`) as a second opinion after the agent's own reasoning.
- Important records:
  - `jev-judge` is the opencode-assets asset `jev-judge-mcp` (`@jkudish/jev-mcp`); both Jev MCPs now read `TYPESAFE_API_KEY`.
- Portability: Text only; no paths.
- Chezmoi: Already managed; updated.
- Verification: Not run (rule text only).

## 2026-12-16T10:45:12+08:00 - Jev scoring threshold and budget

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: AGENTS.md.tmpl ("Code quality review with Jev")
- Summary: Whoever changes code scores it with `jev_review` as part of implementation. Scoring applies only to behavior, public-contract, security, or new feature/class/module changes; docs, config, renames, and ~10-line local fixes are skipped. At most 3 calls per task; every rescore and later review passes the previous response as `previousEvaluation`.
- Important records:
  - Fixes the conflict where Jev ran only during reviews, so implementations were scored inconsistently and never compared with earlier scores.
  - Matching Implementer, `/selfmade/review`, and `/selfmade/adv-review` changes live in opencode-assets.
- Portability: Text only; no paths.
- Chezmoi: Already managed; updated.
- Verification: Not run (rule text only).

## 2026-12-15T17:31:19+08:00 - Pad blank lines before dprint for JS/TS

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `opencode.json` (`formatter`), `scripts/pad-blank-lines.mjs` (new)
- Summary: 新增 formatter `pad-dprint`（.js/.jsx/.ts/.tsx），執行 `node scripts/pad-blank-lines.mjs $FILE --dprint`：先補空行，再在檔案目錄執行 `dprint fmt`。`dprint` 這個 formatter 不再處理這四種副檔名，其他副檔名不變。
- Important records:
  - dprint 只保留空行、不會補空行。這個腳本補兩種：頂層 statement 之間（相鄰 import 除外），以及物件字面量中有任一成員跨多行時的成員之間。成員全是單行的物件不動。JSDoc 跟著成員，空行補在註解上方。
  - 用專案自己的 `typescript` 解析（從檔案目錄往上找）；找不到就不改檔。不新增依賴，不改專案設定。
  - formatter 指令不經過 shell，所以腳本路徑由 template 從 `.chezmoi.homeDir` 組成絕對路徑。
  - `--dprint` 以檔案所在目錄當 cwd 執行 dprint，因為 GHGRS 的 `dprint.json` 在 `src/apps/web`，不在 workspace 根目錄。原本的 `dprint` formatter 也有同樣的限制，沒有修改。
- Portability: 不寫死機器路徑；需要 `node` 和 `dprint` 在 PATH 上。
- Chezmoi: 編輯 modify template，新增 `dot_config/opencode/scripts/pad-blank-lines.mjs`，並套用。
- Verification: `--self-test` 通過（含 CRLF、冪等、單行物件不變）。用拿掉空行的 `filing-extension.service.ts` 副本跑 `--dprint`，exit 0，`filingExtensionApi` 的方法之間補上空行；連跑兩次結果相同。OpenCode 尚未重啟，還沒觀察到 LLM 寫檔後的實際觸發。

## 2026-12-03T13:52:20+08:00 - Add Gemini-Hydrogen omniroute model, rename Codex 6.2 combos

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: `opencode.json` (`providers.omniroute.models`)
- Summary: Added `omniroute/gemini-hydrogen` for the new OmniRoute combo `Gemini-Hydrogen` (`antigravity/gemini-4-hydrogen-sonar` -> `claude/claude-sonnet-5-5` -> `codex/gpt-6-luna`). Renamed `codex-sol` / `codex-astra` display names to GPT-6.2 because the OmniRoute combos now target `gpt-6.2-sol` / `gpt-6.2-astra`.
- Important records:
  - Output limit 65536 follows the Antigravity Gemini output limit; variants stop at `high` (no `xhigh` for Gemini).
  - Combo edits themselves live in the OmniRoute DB on the VPS, not in chezmoi.
- Portability: No paths or machine values.
- Chezmoi: Edited existing modify template.
- Verification: Applied; not tested with a live request.

## 2026-12-01T11:54:41+08:00 - Set global Plane MCP to SideProject

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `opencode.json` (MCP entry owned by opencode-assets)
- Summary: Added a global Plane MCP connection to the `sideproject` workspace at `https://plane.edemilorhea.tw`; other project workspaces remain project-specific.
- Important records:
  - Source asset: `E:/tools/opencode-assets/external-assets.json`, ID `plane-mcp-sideproject`.
  - API key stays in `PLANE_API_KEY`; no credential stored in configuration.
- Portability: Plane server and workspace shared; the API key comes from the machine environment.
- Chezmoi: MCP key is deliberately owned by opencode-assets and passed through by the chezmoi modify template; this changelog is managed by chezmoi.
- Verification: Asset apply succeeded and the global config contains `PLANE_WORKSPACE_SLUG=sideproject`; the Plane tools appeared in OpenCode. No Plane data was changed.

## 2026-11-11T16:30:00+08:00 - Hand oh-my-opencode-slim.jsonc to opencode-assets

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `oh-my-opencode-slim.jsonc` (forgotten), `AGENTS.md.tmpl` (Configuration maintenance)
- Summary: The Slim plugin config belongs with the plugin in opencode-assets. `chezmoi forget` removed it from source state (commit `7df22ea`); opencode-assets now deploys it as global asset `oh-my-opencode-slim-config` with identical content. AGENTS.md now lists plugin config files among opencode-assets responsibilities.
- Important records:
  - The global `apply -Scope global` earlier today ran without arguments and rewrote `config/assets.json` to profile `base` only, dropping `opencode-magic-context` from the selection (the plugin entry stayed in `opencode.json`). Re-applied with `-Profiles base -Assets opencode-magic-context,oh-my-opencode-slim-config`.
- Portability: No paths or machine values.
- Chezmoi: Removed one target; edited AGENTS.md.tmpl.
- Verification: Applied; target file unchanged.

## 2026-11-11T16:00:00+08:00 - Move oh-my-opencode-slim delegation names out of global AGENTS.md

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl` (default implementation flow)
- Summary: The default flow now names only `explore` and `selfmade/subagents/Implementer`. Slim-specific routing (`explorer`/`fixer`, implementation brief) lives in opencode-assets overlays (`orchestrator-implementation-brief`, commit `09c5465`), so it applies only to projects that enable it.
- Portability: No paths or machine values.
- Chezmoi: Edited existing source file.
- Verification: Applied; LF only.

## 2026-11-11T15:00:00+08:00 - Route exploration and implementation to Sonnet subagents

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `oh-my-opencode-slim.jsonc`, `AGENTS.md.tmpl` (Scope And Verification delegation rule)
- Summary: Session history (09-17 to 11-11) showed `Implementer` used twice in total, 118 editing sessions with only 16 using any subagent, and Slim `fixer` inheriting Opus. Slim `explorer` now uses `omniroute/claude-sonnet` variant `low` and `fixer` uses `omniroute/claude-sonnet` variant `medium`. AGENTS.md replaces "keep single-file or tightly coupled edits in the main session" with a default flow: Sonnet explore, handoff with files/evidence/exact change to a Sonnet implementer (`selfmade/subagents/Implementer` or Slim `fixer`), parallel lanes for independent files, primary reviews the diff only. Direct primary edits stay allowed for a few already-located lines.
- Important records:
  - opencode-assets `Implementer.md` (description widened, variant `high` -> `medium`, handoff-only reading) and `CodeInvestigator.md` (prefer Implementer over `general`) changed in the same task.
  - Kratos agents intentionally unchanged.
- Portability: No paths or machine values.
- Chezmoi: Edited existing source files.
- Verification: Applied; live routing not yet tested (needs an OpenCode restart and a real implementation session).

## 2026-11-10T10:03:56+08:00 - Stop Slim subagents from waiting on external-directory and .env prompts

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `oh-my-opencode-slim.jsonc` (new)
- Summary: A background designer waited 8 hours on one `read` of a Temp file. oh-my-opencode-slim's V2 base policy adds `external_directory * ask` and `.env` read `ask`, and the V2 host does not wake the orchestrator for a child permission request. The new user config sets `external_directory: allow` and `.env`/`.env.*` reads to `deny` (`.env.example` allow) for explorer, designer, fixer, oracle, and observer, so they never wait for a reply.
- Important records:
  - Slim appends agent `permission` after its base rules, and V2 uses the last matching rule.
  - Subagent `question` is already `deny` by Slim default. Council and councillors are read-only synthesis agents and were left unchanged.
- Portability: No paths or machine values.
- Chezmoi: Added a new plain target.
- Verification: Applied; `chezmoi status` clean; LF only. Live subagent behavior not yet tested (needs an OpenCode restart).

## 2026-11-09T16:20:00+08:00 - Drop global ask rules so background sessions do not stall

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `modify_opencode.json` (top-level `permissions`)
- Summary: Removed `edit * ask` and `shell * ask`. Background sessions showed a yellow `!` and paused until selected, because `ask` waits for a client reply and the TUI `autoaccept` answers only the visible session. The base policy already allows every action, and all deny rules and the plan allowlist are unchanged.
- Important records:
  - If `cli.json` `session.permissions` is switched back to `prompt` for manual review, re-add the `ask` rules.
- Portability: No paths or machine values.
- Chezmoi: Updated an already managed target.
- Verification: Rendered `opencode.json` has 0 `ask` rules, 20 top-level rules, 180 plan rules; applied, `chezmoi status` clean. Live multi-session behavior not yet tested.

## 2026-11-09T15:30:00+08:00 - Mirror plan shell allows for rtk-rewritten commands

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `modify_opencode.json` (`agents.plan.permissions`)
- Summary: Plan denied `git status` and `git log` because the rtk plugin rewrites them to `rtk git ...` before permission matching. The template now appends `rtk <rule>` for every plan shell allow, so the allowlist is maintained once. Adds `git --version` and `rtk lint *` (rtk rewrites `npm run lint`/`pnpm run lint` to `rtk lint`).
- Important records:
  - Mirrors every allow instead of only the commands rtk rewrites today, so a future rtk rewrite rule cannot silently break plan. `rtk *` stays denied because rtk can wrap any command.
  - The learning agents in opencode-assets (V1 frontmatter, no template) got the same mirror by hand in commit 0bbef76.
- Portability: No paths or machine values.
- Chezmoi: Updated an already managed target.
- Verification: Scoped `chezmoi diff` showed 89 added `rtk` rules; rendered plan permissions total 180; applied. Live Plan-mode behavior not yet tested.

## 2026-11-09T11:00:24+08:00 - Route file work to built-in tools and unblock plan pipelines

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl`, `modify_opencode.json` (`agents.plan.permissions`)
- Summary: `AGENTS.md` gains a "Tool selection" section: `read`, `grep`, and `glob` for file work; `shell` only for what they cannot do. The `plan` shell allowlist drops the file-reading and searching commands (`rg`, `grep`, `Select-String`, `findstr`, `ls`, `dir`, `tree`, `cat`, `head`, `tail`, `wc`, `Get-Content`, `Get-ChildItem`, `where.exe`, `which`, `jq`, `yq`) and adds the output-shaping cmdlets a pipeline needs (`Select-Object`, `Sort-Object`, `Where-Object`, `Group-Object`, `Measure-Object`, `Out-String`, `Format-Table`, `Format-List`, `ConvertFrom-Json`, `ConvertTo-Json`, plus their aliases) and `git rev-parse`, `git stash list`, `chezmoi cat`, `chezmoi execute-template`.
- Important records:
  - The model was replacing `read`/`grep`/`glob` with shell commands in every agent. No instruction asked for that; shell simply had no friction under `autoaccept`. The AGENTS.md rule is the only lever for the `build` agent; removing the read commands from the `plan` allowlist makes that agent unable to take the shell path at all.
  - OpenCode matches every pipeline segment separately, so `Get-Item x | Select-Object Length` was denied in `plan` because `Select-Object` was not listed. `ForEach-Object` and `Invoke-Expression` stay out because their script blocks run arbitrary code.
  - `dotnet build`, `dotnet test`, `npm test`, and the lint/check/typecheck scripts remain allowed as before.
- Portability: No paths or machine values; the Unix aliases were removed together with the pwsh ones because the rule is platform-independent.
- Chezmoi: Updated two already managed targets.
- Verification: `chezmoi execute-template` rendered `opencode.json` as valid JSON with 90 plan permission rules; scoped `chezmoi diff` showed only the intended changes; both targets applied. Live permission behavior was not tested.

## 2026-11-03T15:06:51+08:00 - Manage cli.json keybinds and drop the Claude Code version override

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: `modify_cli.json`, `OWNERSHIP.md`, `../../.chezmoiignore`, `../../run_onchange_after_setup-opencode.ps1.tmpl`, `../../dot_zshrc.tmpl`
- Summary: chezmoi again records the OpenCode keybinds. New `modify_cli.json` owns only `keybinds` in `cli.json` and copies every other key, so OpenCode's runtime writes to theme, thinking, and session state do not cause drift. The `ANTHROPIC_CLAUDE_CODE_VERSION=2.1.280` override is removed; the setup script now clears the user variable instead of setting it, and `.zshrc` no longer exports it.
- Important records:
  - 714ae54 (2026-10-07) ignored the whole `cli.json`, which dropped the keybinds from version control together with the runtime state.
  - `@ex-machina/opencode-anthropic-auth@next` (2.0.0-next.6) bundles `CLAUDE_CODE_VERSION = '2.1.280'` in `dist/constants.js`, so the override is no longer needed and would only hold back later plugin updates. opencode-assets keeps `distTag: "next"` and dropped its workaround note.
- Portability: The keybinds contain no paths or machine values.
- Chezmoi: Added `modify_cli.json`; removed the `cli.json` ignore rule; updated the setup script, `.zshrc` template, and OWNERSHIP.
- Verification: Scoped `chezmoi diff` for `cli.json` is empty on this machine (current file kept byte-for-byte). `execute-template` with empty stdin renders `$schema` plus the keybinds. The user variable was cleared on this machine directly; the setup script reruns on the next full apply. Live keyboard behavior was not tested.

## 2026-11-03T00:15:12+08:00 - Document snapshot ownership of cli.json and assets.json

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: `OWNERSHIP.md`
- Summary: `cli.json` was still listed as chezmoi-owned although `.chezmoiignore` excludes it. OWNERSHIP now states that `cli.json` and `config/assets.json` are per-machine files carried by the system_reinstall_tools snapshot, and the new-machine step no longer names the nonexistent `core` profile.
- Important records:
  - system_reinstall_tools backs up both files and runs the opencode-assets preset after restore, so `apply -Scope global` reuses the machine's previous selection.
- Portability: No paths or machine values were added.
- Chezmoi: Updated managed documentation only; ignore rules unchanged.
- Verification: Inspected the edit. No functional check run.

## 2026-10-31T19:35:08+08:00 - Bootstrap missing OpenCode assets and restore local CLI preferences

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: Local OpenCode assets deployment; unmanaged `cli.json`
- Summary: Installed 27 assets through opencode-assets using the base, fable, learning-agents, and adversarial profiles, plus chezmoi-management, opencode-magic-context, change-verification, implementation-understanding-tutor, init, and typesafe-ai with their dependencies. Restored CLI preferences from the chezmoi history immediately before 714ae54, including the alt+m leader and Tab agent cycling.
- Important records:
  - The private asset repository was accessible through SSH, not HTTPS authentication. The generated assets command records this machine's checkout location.
  - Kept the existing decision to leave cli.json unmanaged; no ignore rule was removed. Restoring this machine does not restore CLI preferences automatically on future machines.
  - Kept Magic Context and did not install DCP or dcp-notify. Jev and Locu remain uninstalled because their required environment variables are absent. Other account-dependent optional integrations were not enabled.
- Portability: Asset paths are resolved by the installer per machine. No credential or shared absolute checkout path was added.
- Chezmoi: Updated only this changelog; assets remain installer-owned and cli.json remains intentionally ignored.
- Verification: Installer exited successfully and saved the 27-asset lock and machine selection. Scoped chezmoi diff for opencode.json was empty after deployment. Restored cli.json uses LF only. Live plugin loading, model authentication, and keyboard behavior were not tested.

## 2026-10-21 - Adopt OpenCode 2.1 todo list, drop ignored instructions

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `modify_opencode.json`
- Summary: Added `experimental: { todo: true }` (OpenCode v2.1.0 restores `todowrite` and the TUI todo list). Removed `instructions: ["AGENTS.md"]` because V2 ignores that field and auto-loads AGENTS.md.
- Portability: No machine-specific content.
- Chezmoi: Updated the modify template and applied it.
- Verification: Deployed `opencode.json` contains `experimental.todo` and no `instructions` key.

## 2026-10-05 - Disable native compaction for Magic Context

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `modify_opencode.json`
- Summary: Added `compaction: { auto: false, prune: false }` because Magic Context (`@cortexkit/opencode-magic-context@0.45.0`) replaces DCP and native compaction. DCP and dcp-notify were removed through opencode-assets. `~/.config/cortexkit/magic-context.jsonc` (historian/dreamer = `omniroute/claude-sonnet`) is not chezmoi-managed.
- Portability: No machine-specific content.
- Chezmoi: Updated the modify template and applied it.
- Verification: Deployed `opencode.json` shows the compaction block; source keeps LF.

## 2026-10-01 - Resolve AGENTS.md rule conflicts

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `dot_config/opencode/AGENTS.md.tmpl`; unmanaged `~/AGENTS.md`
- Summary: Added a precedence rule to `Working style`: when a skill, injected output style (for example OmniRoute Ponytail), or persona rule conflicts with AGENTS.md, AGENTS.md wins, and marker comments, test files, or verification not called for by AGENTS.md must not be added. Rewrote `~/AGENTS.md` to keep only the unique preferences: removed the Claude Code "MANDATORY backslashes" section (it contradicted the forward-slash rule and referenced `MultiEdit`/`file_path`, which OpenCode lacks), removed the duplicate Traditional Chinese rule, and aligned the edit-authorization wording with the global rule.
- Portability: No machine-specific content.
- Chezmoi: Updated the template source and applied it with this changelog.
- Verification: Template keeps LF line endings; `~/AGENTS.md` keeps CRLF; scoped `chezmoi status` is clean after apply.

## 2026-09-30 - Route OpenCode through OmniRoute with Codex fallback

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `modify_opencode.json`; OmniRoute local combo `Opus 5.5 with Codex fallback`
- Summary: Created a priority combo with `claude/claude-opus-5-5` first and `codex/gpt-6-astra` second. OpenCode's default, plan, general, and explore models now point to the combo through OmniRoute at `http://127.0.0.1:20128/v1`.
- Important records:
  - The OpenAI-compatible OpenCode provider reads its credential from the local-only `OMNIROUTE_API_KEY` environment variable. No credential is stored in chezmoi.
  - The API key was configured as a user environment variable. Authenticated `/v1/models` discovery returned 805 models and included the combo.
- Portability: Uses loopback and an environment-variable credential; no host-specific filesystem path or secret was added.
- Chezmoi: Updated the managed template source and applied it with the changelog to the exact targets.
- Verification: The combo exists with Opus before Codex and `priority` strategy; authenticated model discovery lists it; the applied OpenCode config selects it by default and scoped chezmoi status is clean. No inference request was sent, so live generation and upstream fallback remain untested.

## 2026-09-25T14:42:06+08:00 - Make sure `opencode` runs V2 after setup

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: chezmoi root `run_onchange_after_setup-opencode.ps1.tmpl`
- Summary: On the machine of user `TC`, the migration succeeded, but `opencode` still ran V1 1.18.31. V1 then failed on the migrated V2 database ("Database is not empty and has no session table"); the TUI showed it as a silent hang. Setup now removes bun's V1, puts `~/.opencode/bin` first, and fails unless `opencode` resolves to V2.
- Important records:
  - Root cause 1: V1 removal checked the hard-coded `~/.bun/install/global/node_modules/opencode-ai`. That machine's bun is from scoop (`BUN_INSTALL=scoop/persist/bun`), so V1 stayed. `Remove-BunV1` now asks bun (`bun pm ls -g`) and runs on every setup, not only inside the one-time migration, because the migration had already finished there.
  - Root cause 2: `Set-UserPath` appended `~/.opencode/bin`, so bun's shim earlier in the user PATH won. It now puts the folder first in the user PATH.
  - Root cause 3: the script printed "Complete" without checking the result. `Resolve-OpenCodeCommand` walks the system PATH, then the user PATH (`.exe`, `.cmd`, `.bat`, `.ps1`), and the script throws with the shadowing file when it is not `~/.opencode/bin/opencode.exe`. chezmoi then reruns the script on the next apply.
  - A shim in the system PATH still wins over the user PATH; the check reports it instead of editing the system PATH (that needs admin rights).
- Portability: No machine-specific paths.
- Chezmoi: Updated the script source; it reruns on every machine because its content changed.
- Verification: The rendered script parses. A sandbox copy of `Resolve-OpenCodeCommand` with a fake PATH picked the bun shim when `~/.opencode/bin` was appended (reproducing the bug), picked V2 when it was first, and picked a system-PATH shim over both. `chezmoi apply` on this machine moved `~/.opencode/bin` to position 0 of the user PATH and printed "'opencode' resolves to ...\.opencode\bin\opencode.exe (2.0.15)". Not yet run on the affected machine.

## 2026-09-25T14:27:11+08:00 - Let a locked legacy folder no longer abort OpenCode setup

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: chezmoi root `run_onchange_after_setup-opencode.ps1.tmpl`
- Summary: On another machine (user `TC`), the legacy migration moved the data and retired `~/.opencode-v2`, then failed to rename `~/.config/opencodev2` ("being used by another process"). The throw aborted the script before the binary, PATH, and environment steps, and `chezmoi update` exited 1. Retiring a legacy root is now best effort.
- Important records:
  - New `Invoke-RetireRoot`: stops processes whose executable lives inside the retired root (for example an MCP server left by the old service), retries the rename 5 times at 2-second intervals, then warns with the processes that reference the path and the exact `Rename-Item` command to finish by hand. Setup continues.
  - The "close every OpenCode window" gate now applies only while data still needs to move, so a rerun after a partial migration no longer blocks on a running OpenCode.
  - Removing V1 leftovers under `~/.config/opencode` warns instead of failing.
  - A process whose current directory is inside the folder (terminal, editor) cannot be detected without extra tools; the warning names that as the usual cause.
- Portability: No machine-specific paths.
- Chezmoi: Updated the script source; chezmoi reruns it on every machine because its content changed. On machines without legacy roots it is a no-op.
- Verification: The rendered script parses. A sandbox test in a temp folder confirmed that a folder held by a process's working directory produces the warning and returns without throwing; a folder with a running executable inside has that process stopped and is renamed; an unlocked folder is renamed. `chezmoi apply` on this machine printed "Binary 2.0.15 already installed"; `chezmoi status` is clean.

## 2026-09-25T03:56:40+08:00 - Hand OpenCode assets to the private opencode-assets repository

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: removed `agent/`, `commands/`, `plugins/`, `config/`, `scripts/`, `tests/`, `vendor/fable-method.json`, `docs/understand-anything-guide.md`, `opencode-mem.jsonc`, `opencode.json.tmpl`; added `modify_opencode.json`; updated `AGENTS.md.tmpl`, `OWNERSHIP.md`; chezmoi root: removed `dot_agents/`, `run_onchange_after_install-opencode-external-assets.ps1.tmpl`, `run_onchange_after_build-opencode-mem.ps1.tmpl`; updated `run_onchange_after_setup-opencode.ps1.tmpl`, `.chezmoiremove`.
- Summary: The private repository `Edemilorhea/opencode-assets` (local `E:/tools/opencode-assets`) now owns every OpenCode extension: own agents, commands, plugins, and skills; third-party skills, plugins, and MCP servers; the Fable payloads; opencode-mem; rtk; and the `plugins` and `mcp` keys of `opencode.json`. chezmoi keeps the OpenCode binary, PATH, `opencode.json` (other keys), `cli.json`, `dcp.jsonc`, `AGENTS.md`, and `docs/tool-command-lifecycle.md`.
- Important records:
  - `modify_opencode.json` renders the shared config and copies `plugins` and `mcp` from the current file, so each machine keeps its own plugins and MCP servers. It writes nothing when the result is unchanged. The output is plain JSON with sorted keys; comments are gone.
  - The selfmade agent model overrides moved from `opencode.json` into each agent's frontmatter `model:` in the assets repository.
  - `setup-opencode` no longer installs rtk; the `rtk` asset does (now 0.50.0). It still installs OpenCode 2.0.15, sets PATH and `ANTHROPIC_CLAUDE_CODE_VERSION`, and runs the one-time legacy migration.
  - `.chezmoiremove` deletes the old deployed manager, catalog, `config/assets/*` (except `fable`, which the `fable-pack` asset now owns), and the `.agents` marker and manifest. Deployed agents, commands, plugins, and skills stay in place; the asset manager adopted them.
  - Other machines: after `chezmoi update`, clone the assets repository and run `./opencode-assets.ps1 apply -Scope global -Profiles core,integrations -Adopt` once. Until then, their existing deployed files keep working, but nothing updates them.
- Portability: No machine-specific paths in chezmoi. The assets repository path is written only into the deployed `/selfmade/assets` command at install time.
- Chezmoi: removed sources with `git rm`; added `modify_opencode.json`; appended `.chezmoiremove` entries.
- Verification: `opencode-assets apply -Scope global -Profiles core,integrations -Adopt` exited 0; `status` shows 47 assets installed with no drift; `doctor` valid. `chezmoi apply --force` exited 0 and `chezmoi status` is clean. The rendered `opencode.json` keeps 4 plugins and 5 MCP servers. OpenCode restarted its service during apply because `opencode.json` changed; MCP servers reconnected afterward.

## 2026-09-25T02:05:11+08:00 - Give skills, agents, and commands one home each

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: `skills/` (retired), `commands/{selfmade/consult,selfmade/fable-method,selfmade/fable-loop,selfmade/fable-judge,selfmade/adv-review,verify-change}.md`, `agent/selfmade/fable-agent.md`, `scripts/validate-agents.ps1`, `AGENTS.md.tmpl`, `config/skills-registry.md`, `config/assets/fable/**`, `config/assets/skills/{init,implementation-understanding-*-contract}/SKILL.md`; chezmoi root `.chezmoiremove`
- Summary: Moved all nine chezmoi-managed global skills to `~/.agents/skills`, so OpenCode and Codex read one skill root. Moved the Fable commands into `commands/selfmade/`, removed `/verify-change`, added `/selfmade/consult`, and made `/selfmade/adv-review` call `jev_review` for code fixes and implementations.
- Important records:
  - Fable commands are now `/selfmade/fable-method`, `/selfmade/fable-loop`, and `/selfmade/fable-judge`. Their `FABLE_COMMAND_ENTRY` markers, `fable-agent.md`, `AGENTS.md`, the registry, and the vendored payload text use the new names.
  - `validate-agents.ps1` moved from `agent/selfmade/scripts/` to `scripts/` so the agent scan root holds only agent files.
  - Only the four implementation-understanding contract skills set `metadata.opencode/autoinvoke: false`; the tutor loads them by ID. Every skill the user may need directly stays advertised, because the user does not memorize skill names. `opencode-assets apply -Scope global -Profiles core` redeployed the copy-template skills.
  - `DISCORD_BOT_SDK_PLAN.md` and `/discord-bot-sdk` moved out of the global config into the `opencode-remote` repository as `.opencode/DISCORD_BOT_SDK_PLAN.md` and `.opencode/commands/discord-bot-sdk.md` (uncommitted there). The command now reads the plan by its project-relative path.
  - Outside chezmoi: deleted the `~/.claude/skills` junctions, `~/.claude/commands`, seven orphan `~/.agents/skills/source-command-*` skills, and the unused CIF rule in `~/AGENTS.md`.
- Portability: No new machine-specific paths. `.chezmoiremove` removes the old targets on other machines.
- Chezmoi: Renamed source paths with `git mv`; added `commands/selfmade/consult.md`; removed `commands/verify-change.md`; appended removals to `.chezmoiremove`.
- Verification: Scoped `chezmoi apply` exited 0. The nine old skill copies matched the new ones before deletion, and `~/.config/opencode/skills` is gone. `opencode-assets apply` exited 0. Manually edited source files contain no CR bytes. OpenCode was not restarted in this session.
## 2026-09-24T11:00:59+08:00 - Run V2 as the only OpenCode at its default paths

- Status: Partial
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: whole config root; chezmoi root scripts `run_onchange_after_setup-opencode.ps1.tmpl` (renamed from `setup-opencode-v2`) and `run_onchange_after_install-opencode-external-assets.ps1.tmpl`; `.chezmoiignore`, `.chezmoiremove`; `~/.config/psmux/psmux.conf`.
- Summary: V2 now reads `~/.config/opencode` directly and is launched as `opencode`. `opencode2.cmd`, `~/.config/opencodev2`, `~/.opencode-v2`, and every junction between them are retired.
- Important records:
  - Moved from `~/.config/opencodev2/opencode`: `opencode.json`, `cli.json`, `dcp.jsonc`, `plugins/{dcp-notify,handoff,locu,rtk}`. `tools/locu` became real files at `plugins/locu/core`.
  - The two retired changelogs are kept here as `CHANGELOG-opencodev2.md` and `CHANGELOG-opencode-v2-install.md`.
  - Deleted V1-only files and listed them in `.chezmoiremove`: `tui.json`, `fallback.json`, `model-fallback.json`, `kdco-notify.json`, `smart-title.jsonc`, `package*.json`, `bun.lock`, `lib/`, `tools/`, V1 plugins (`kdco-primitives`, `notify`, `openai-usage*`, `selfmade/mandatory-format`, unmanaged `rtk.ts`), `scripts/{oc-model.ps1,apply-model-fallback-patch.mjs}`, `config/model-tiers.json`, their tests, and `commands/fallback-status.md`. The tracked `.opencode/` files were deleted from the source; the setup script removes the directory. `opencode.json` keeps the port status of every V1 plugin.
  - Setup script: installs the binary to `~/.opencode/bin` (official installer path), replaces `~/.opencode-v2` on the user PATH, and sets the user variable `ANTHROPIC_CLAUDE_CODE_VERSION=2.1.280`. A one-time migration stops the old service, refuses to run while any `opencode` process is open, moves `xdg/{data,state,cache}/opencode` to the default XDG paths (credentials live in the data database), renames any V1 copy there to `*.v1-retired-<stamp>`, moves `service.json`, removes every bridge link, renames both old roots to `*.retired-<stamp>`, deletes untracked V1 leftovers (`node_modules`, `.opencode`, `vendor/office-mcp`, `antigravity-accounts.json`), and runs `bun remove -g opencode-ai` when V1 is still installed.
  - Asset Manager catalog: runtime `v1` removed; `v2` now has `command: opencode` and `configRoot: ~/.config/opencode`. The V1-only `gsd` and `ponytail` assets and profiles were removed.
  - `AGENTS.md` replaces "V1 and V2 boundaries" with a short "OpenCode layout" section. `adv-review` and `worklog` drop V1 names.
- Portability: No new absolute paths. The migration is idempotent and runs on any Windows machine that still has the old layout; on a clean machine it is skipped.
- Chezmoi: files moved with `git mv`; source updated, not yet applied or pushed.
- Verification: Asset Manager `plan -Runtimes v2` against the new catalog succeeded. The rendered setup script parses with no errors. `chezmoi status` shows only the intended OpenCode and psmux changes plus unrelated `.config/nvim` source edits that another session was making at the same time; they are not part of this commit. Remaining: close OpenCode, run the scoped apply, and confirm `opencode` starts with existing sessions and credentials.

## 2026-09-24T01:13:30+08:00 - Tighten shared commands and skills

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: `commands/{discord-bot-sdk,fallback-status,message-next,message-steer}.md`,
  `commands/selfmade/{review,adv-review,worklog}.md`, `skills/{change-verification,feature-flow-explainer,linear-workflow,office-documents,vibe-coding-tutor}/SKILL.md`,
  and `config/assets/skills/implementation-understanding-quality-contract/SKILL.md`
- Summary: Removed redundancy and fixed inconsistent logic while keeping each command's and skill's behavior.
- Important records:
  - `review.md` keeps the `validate-agents.ps1` contract (`agent: build`, `subtask: false`, "Review the supplied diff/files directly", no numbered "Load the ... skill" step) and now calls `jev_review` per the `jev-review` skill.
  - `adv-review.md` maps each lens to its V1 name and V2 path-derived agent ID.
  - `message-next.md` and `message-steer.md` no longer force verification beyond what the active task requires.
  - `fallback-status.md` gained frontmatter and states that the tool is V1-only.
  - `feature-flow-explainer` replaced the missing `understand-explain` routing row with `implementation-understanding-tutor`.
  - `vibe-coding-tutor` output shape now follows all Teaching Framework sections; `change-verification` reports pre-existing failures as `UNRELATED`.
  - `AGENTS.md.tmpl`: once `jev-review` runs, its skill governs rescoring and per-round validation; the data-leak rule still applies. Removed the empty `skills/browser-automation/` directory (never managed).
  - The quality-contract checklist edit was applied to the Asset Manager source and its `~/.agents/skills` copy, so a reinstall keeps it.
- Portability: Replaced user-specific absolute paths with `~/.config/opencode/...`, `~/Documents`, and `$env:LOCALAPPDATA/...`.
- Chezmoi: Already managed; targets edited, then copied to source. Not committed or pushed.
- Verification: `chezmoi status ~/.config/opencode` is clean; edited files are LF-only. Functional behavior not executed.

## 2026-09-22T09:25:00+08:00 - Allow Magic Context in the ESG project

- Status: Partial
- Machine: TC-TSENG
- Platform: Windows 10.0.26200 amd64
- Scope: `opencode.json.tmpl`
- Summary: Removed the V1 global DCP registration so Magic Context no longer detects a global V1 DCP conflict. The V2 global DCP registration remains available for ordinary V2 projects; this project requests a project-level DCP exclusion.
- Important records:
  - The project historian uses `anthropic/claude-sonnet-5`.
  - OpenCode's official V2 documentation does not document a project-level inherited-plugin exclusion syntax; the project uses the V2 negative entry as an experimental compatibility attempt.
- Portability: No machine-specific path or credential was added.
- Chezmoi: Updated the managed V1 template and applied it to the runtime target.
- Verification: Source and target synchronization and plugin startup logs remain to be checked after service restart.
- Remaining: Confirm whether the V2 negative plugin entry prevents `@tarquinen/opencode-dcp@3.2.0` from loading for this project.

## 2026-09-22T11:29:16+08:00 - Give the Asset Manager a V1/V2 runtime dimension

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows 10.0.26200 amd64
- Scope: `scripts/opencode-assets.ps1`, `config/external-assets.json`,
  `config/skills-registry.md`, and the repository-root
  `run_onchange_after_install-opencode-external-assets.ps1.tmpl`
- Summary: The Asset Manager now installs for OpenCode V1, V2, or both, and
  refuses assets whose payload cannot run on a selected runtime instead of
  silently installing a broken one. Catalog schema moved to 5, the lock to 3,
  and the project manifest to 3.
- Important records:
  - New `runtimes` catalog block declares each runtime's command, config root,
    and plugin config key. `{configRoot}` in a target path is expanded per
    runtime. `OPENCODE_ASSETS_V1_CONFIG_ROOT` and
    `OPENCODE_ASSETS_V2_CONFIG_ROOT` override the root on a machine that does
    not isolate V2.
  - `Get-CanonicalPath` resolves every path segment through reparse points. When
    two runtimes resolve one target to the same real path, the manager installs
    once and records both runtime IDs. `agent/`, `commands/`, `skills/`, and
    `.oh-my-opencode-slim/` are junctions, so they install once; `plugins/` and
    `opencode.json` are separate, so they install once per runtime. Narrowing
    the runtime set now deletes the orphaned copy instead of leaking it.
  - `Set-ManagedPluginSpec` no longer refuses a config that already has the
    V2-native `plugins` key. It writes the spec under each selected runtime's own
    key, preserves hand-written `{ package, options }` entries, and strips the
    spec from a deselected key. The lock records `pluginConfig` as key/spec
    pairs; legacy `pluginSpecs` entries are read as the V1 `plugin` key.
  - Slim8 global tombstones are written for every known runtime config root, not
    only the selected ones, because a global copy in any root would shadow the
    project skills. Backup metadata moved to schema 2 with one record per target;
    restore still accepts schema 1.
  - Per-asset `runtimes` and `runtimeBlocked` drive the refusal. Default is every
    known runtime. `apply` throws unless `-SkipUnsupported` is passed; `list`,
    `plan`, `status`, and `doctor` report the reason; the TUI renders the item as
    `[-]` and cannot select it. A new TUI page picks runtimes after scope.
  - Runtime compatibility was verified against upstream code, not assumed:
    `oh-my-opencode-slim@2.2.22` exports both `server` and `setup`;
    `@dietrichgebert/ponytail` 4.9.0 and 4.10.0 default-export a V1 plugin
    function; `@opengsd/gsd-core` 1.10.0 and 1.14.0 deploy
    `.opencode/plugins/gsd-core.js`, which exports `{ server }` only. `gsd` and
    `ponytail` are now declared V1-only with those reasons.
  - V2 normalizes supported V1 config, so `mcp.<name>` and `permission.<key>`
    stay in V1 shape and work on both runtimes. Only the plugin key needed to
    diverge.
  - Fixed two latent bugs found while testing: `Test-Catalog` threw on an empty
    `overlays` array, and the removal manifest rebuild lacked `runtimeIds`.
  - `doctor` gained a runtime report, a shared-path report that proves which
    junctions really collapse, and `driftReasons` on each row.
  - The global lock path now comes from `managerPaths.globalLock` instead of a
    hardcoded V1 path. It stays one file, with runtime ownership per entry.
- Portability: All catalog paths stay `~`-relative. The V2 root matches the
  convention already hardcoded in `run_onchange_after_setup-opencode-v2.ps1.tmpl`
  and is overridable by environment variable for other machines.
- Chezmoi: Updated four existing managed files and applied the three under
  `dot_config/opencode`. The lock files and `.agents/skills` payloads remain
  outside chezmoi by design.
- Verification: `pwsh` parsed the script cleanly and `chezmoi status` for the
  three applied targets is clean and LF-only. Throwaway catalogs in `%TEMP%`
  exercised shared-target dedupe, per-runtime splitting, stale-path pruning on
  narrowing, the explicit-asset refusal, `status` reporting `unsupported`, the
  plugin key matrix across v1/v2/v1+v2 transitions with a hand-written V2 entry
  present, and removal cleanup; all probe fixtures were deleted afterwards.
  `slim8-migration -MigrationMode plan` against the pinned revision reported one
  deduplicated target covering both runtimes with tombstones ready.
  `apply -Scope global -Profiles core -Runtimes v1,v2` re-recorded the 16 core
  assets, and `doctor -Scope global` now reports `valid=True` with zero drift.
  The interactive TUI was not launched. The two legacy `claude-marketplace`
  entries still carry no runtime IDs and will show `runtime-coverage` drift until
  the `claude` profile is re-applied.
  `run_onchange_after_install-opencode-external-assets.ps1` remains pending in
  `chezmoi status`; its only effect is the global apply already performed.

## 2026-09-22T11:05:00+08:00 - Drop three v1 plugins that builtins or skills already cover

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: `opencode.json`
- Summary: Removed `opencode-large-image-optimizer`, `opencode-chrome-devtools`, and `opencode-command-inject` from the v1 `plugin` array, and added an `attachment.image` block so image downscaling keeps the behavior the removed plugin provided.
- Important records:
  - `opencode-large-image-optimizer` duplicated a builtin. V1 already resizes image attachments through `attachment.image`, and v2 renamed the same settings to `media.image`. The plugin targeted 1568px, Anthropic's internal downscale target, while the builtin defaults to 2000px, so the new block pins 1568px to preserve behavior. The builtin covers prompt attachments and the `read` tool; images returned by MCP or other plugin tools are the one case the plugin also caught.
  - `opencode-chrome-devtools` shipped only 7 basic CDP tools. A string scan of its bundle found no `Performance.`, `Network.enable`, `Runtime.consoleAPICalled`, `Profiler.`, or `Tracing.` usage, so it never provided the DevTools capabilities its name suggests. The `playwright`, `playwright-cli`, `playwright-trace`, and `agent-browser` skills already cover v1 browser work. Its only unique ability was attaching to an arbitrary external CDP endpoint, such as an Electron app.
  - `opencode-command-inject` auto-generated `/make:<target>`, `/<runner>:<script>`, and `/skill:<name>` commands. Skills and argument substitution are native in both versions, so only Makefile and package-script discovery was lost. Restore it by putting `"opencode-command-inject@1.3.0"` back in the array.
  - None of the three can run in v2 anyway: all are v1 implementations with no `Plugin.define` or `setup()` export.
- Portability: The `attachment.image` block contains only numeric limits. No machine path was added.
- Chezmoi: Updated `dot_config/opencode/opencode.json.tmpl`.
- Verification: `chezmoi diff` showed only the three removals, the removal comment, and the new `attachment` block; `chezmoi apply` and a follow-up scoped `chezmoi status` both exited clean. The file keeps its existing JSONC comment style. Runtime behavior is unverified until v1 restarts.

## 2026-09-22T10:12:00+08:00 - Correct the V1 and V2 boundaries in AGENTS.md

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / AMD64
- Scope: `AGENTS.md`
- Summary: Replaced the "V1 and V2 boundaries" section with the layout that the two installations actually use. The old text claimed that V1 reads `command/` and V2 reads `commands/`, and that the two versions share one configuration tree.
- Important records:
  - `~/.config/opencode/command/` does not exist. Both versions read `commands/`. V1 documents plural subdirectory names with singular names kept for backwards compatibility, so the old rule had no basis.
  - The versions do not share one configuration tree. V1 uses `~/.config/opencode`; V2 uses `~/.config/opencodev2/opencode`, because `opencode2.cmd` sets `XDG_CONFIG_HOME` to `~/.config/opencodev2`. Only `agent/`, `commands/`, `skills/`, `.oh-my-opencode-slim/`, and `AGENTS.md` are linked back to the v1 tree.
  - `opencode.json`, `plugins/`, terminal preferences, and data directories are separate per version. V1 uses the singular `plugin` array and `tui.json`; V2 uses the plural `plugins` array and `cli.json`. `tools/` reaches V1 only, because V2 removed file-based custom tools.
  - Verified against the running v2 service rather than documentation alone: `opencode2 api get /api/agent` returns path-derived IDs such as `selfmade/subagents/CodeInvestigator` while the v2 `opencode.json` defines no `agents`, which proves v2 loads the shared `agent/` directory. `api get /api/command` matches `~/.config/opencode/commands/` exactly.
  - The path-derived agent ID rule and the shared-`skills/` installation rule were correct and were kept.
- Portability: The section names `~/.config/opencodev2` and `~/.opencode-v2`, which exist only on this machine, inside a paragraph that already declares them machine-specific. No other file gained a machine path.
- Chezmoi: Updated `dot_config/opencode/AGENTS.md.tmpl` and applied it.
- Verification: `chezmoi diff` showed only the intended section; `chezmoi apply` and a follow-up scoped `chezmoi status` both exited clean. The template remains LF-only.

## 2026-09-21T22:49:19+08:00 - Templatize MCP server paths and repair them on this machine

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Microsoft Windows NT 10.0.26200.0 / X64
- Scope: `opencode.json`, now `opencode.json.tmpl`
- Summary: `jev-review`, `office-mcp`, and `markitdown` all reported `Failed`
  in the MCP server list because the config hard-coded `C:\Users\tc_tseng\...`
  absolute paths from the machine that installed them, and none of the three
  servers existed here. The MCP paths are now rendered from
  `.chezmoi.homeDir`, `jev-review` and `markitdown` are installed locally, and
  `office-mcp` is disabled until its sources are restored.
- Important records:
  - The 2026-09-21T10:22:31 entry already predicted this: it recorded the
    `tc_tseng` literals as a known portability debt to "convert to a template
    when a second machine or user is added". This is that second machine.
  - `jev-review` was re-cloned from https://github.com/NiazMorshed2007/jev-review
    at commit `57690af54ef7d862c2483342c1e61c14dffcf727` into
    `~/.local/share/opencode/jev-review`, per the earlier entry's recovery
    note. The committed `dist/server.js` runs directly; no `npm install` ran.
    That directory stays unmanaged because `.chezmoiignore.tmpl` excludes
    `~/.local/share/opencode/` on Windows.
  - `markitdown-mcp` 0.0.1a7 was installed with `pip install markitdown-mcp`
    into the user Python 3.13 at
    `~/AppData/Local/Programs/Python/Python313`. Its console script is already
    on PATH, so the config keeps the bare `markitdown-mcp` command and needs no
    path template.
  - `office-mcp` is a locally built Python server. Neither chezmoi nor any
    changelog records an upstream, and `~/.local/share/opencode/office-mcp`
    does not exist here, so it cannot be rebuilt. Its entry is kept, templated,
    and set to `"enabled": false` with a comment describing how to restore it.
    The `office-documents` skill stays unusable until then.
  - `JEV_API_KEY` is still unset on this machine. The server starts and lists
    `jev_review` without it; the key is only needed when the tool is called.
- Portability: All MCP paths now render from `{{ .chezmoi.homeDir }}`, which
  chezmoi returns with forward slashes on Windows, so the rendered JSON needs
  no backslash escaping and matches the repository's forward-slash convention.
  Remaining machine-specific assumption: both `jev-review` and `office-mcp`
  expect their unmanaged directories under `~/.local/share/opencode/`, which
  every new machine must recreate by hand.
- Chezmoi: renamed `dot_config/opencode/opencode.json` to
  `dot_config/opencode/opencode.json.tmpl` and templated its MCP paths.
- Verification: `chezmoi status` is empty for the applied target. The rendered
  `~/.config/opencode/opencode.json` contains no `tc_tseng` occurrence and is
  pure LF. `git -C ~/.local/share/opencode/jev-review rev-parse HEAD` reports
  `57690af54ef7d862c2483342c1e61c14dffcf727` and `dist/server.js` exists;
  `node --version` is v24.15.0, above the required 20. `markitdown-mcp --help`
  runs and confirms STDIO is its default transport. Live MCP startup for this
  v1 config is unverified; restart OpenCode v1 to load it.

## 2026-09-21T18:15:00+08:00 - Strengthen command and process lifecycle safety

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `AGENTS.md.tmpl`
- Summary: Added an explicit lifecycle gate for shell commands, persistent services, test servers, readiness probes, PID cleanup, and timeout handling.
- Important records:
  - Foreground servers, watchers, TUIs, polling loops, and log followers are prohibited.
  - A process started for a task must have a recorded PID and bounded cleanup path.
- Portability: Uses Windows `Start-Process -PassThru` wording while retaining platform-neutral lifecycle rules.
- Chezmoi: Updated the managed shared agent instructions.
- Verification: Source edit completed; scoped apply and runtime behavior verification remain pending.

## 2026-09-21T18:30:00+08:00 - Keep Opus 5 as the default model and limit Fable to adversarial agents

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: `opencode.json`
- Summary: Set the global model and the `plan` agent to `anthropic/claude-opus-5` so new sessions no longer default to the more expensive Fable model.
- Important records:
  - `plan` is the configured default primary agent, so its model determined the effective default. `general` is a subagent and cannot be a default primary agent.
  - `Skeptic` and `RedTeam` intentionally keep `anthropic/claude-fable-5-1`; manual model selection is unaffected.
- Portability: Model identifiers only; no machine-specific values.
- Chezmoi: Updated the managed V1 configuration source.
- Verification: Source edit completed; scoped apply and a new-session model check remain pending.

## 2026-09-21T16:21:23+08:00 - Make implementation-understanding output readable: scenario sentence first, author checklists internal

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: config/assets/skills/implementation-understanding-tutor/{SKILL.md,
  references/full-feature-example.md, evals/evals.json},
  config/assets/skills/implementation-understanding-code-teach-contract/SKILL.md,
  config/assets/skills/implementation-understanding-quality-contract/SKILL.md,
  config/assets/skills/implementation-understanding-report-contract/SKILL.md
- Summary: A live Code Teach session on a 1043-line handler showed the skill
  was complete but painful to read: six meta headings per guided unit, the
  same method rendered three times (map, five-field causal node, walkthrough),
  a `Confirmed` tag on every paragraph, and no fixed slot answering "why does
  this code exist" in the user's language. The reader's own words were "我根
  本不知道你為了什麼而做". Rewrote the output rules so the author's
  completeness checks stay internal and the reader gets a scenario sentence
  before every code block.
- Important records:
  - Explanation chain is now `為了什麼 → Responsibility → Input/Pre-state →
    Result → Handoff → Downstream impact`. The new first slot is a scenario
    sentence in user-facing language, taken from the shared example; the
    example is promoted from decoration to skeleton.
  - Reading budget is measured in structural elements (1 diagram or table,
    3 code blocks per round), not code lines. Progress, lens, and goal
    collapse to one opening line; content headings are named by question or
    scenario step, not work stage.
  - The five-field causal node is now an internal self-check in
    code-teach-contract ("內部 Causal Node"); it is not rendered. The
    Method-chain map is the only diagram in a Code unit.
  - Confidence: `Confirmed` is the default and not written; only `Inferred`
    and `Unknown` are labelled, with reasons.
  - Evidence rules (file:line-range, caller-first, Unknown over invention)
    are unchanged; they caught a wrong claim during the session and stay.
  - Guided and Focused skeletons in the tutor were replaced; Report six-layer
    headings are unchanged. full-feature-example.md Layer 4 groups now open
    with a scenario sentence instead of a rendered node. evals.json
    assertions 4, 7, 8, 9, 10, 11, 12 updated to the new format.
  - `opencode-assets.ps1 -Assets <ids>` still applies the whole profile
    recorded in assets.lock.json (`core`), so the sync re-ran all 16 core
    assets including skills-cli clones. First attempt hit the 120 s tool
    timeout mid-clone; second attempt completed. Lock file is not managed.
- Portability: No absolute paths added; all content is prose and JSON.
- Chezmoi: Updated six managed files under
  dot_config/opencode/config/assets/skills/implementation-understanding-*.
  Applied the four skill directories with scoped `chezmoi apply`, then
  synced ~/.agents/skills copies via the core asset profile.
- Verification: evals.json parses. Grep for `five-field`, rendered `causal
  node`, `閱讀進度`, `本次理解目標`, `Evidence 與導讀` finds only internal-check
  or negative-example mentions. All six source files LF-only. Scoped
  `chezmoi status` is clean for the four skill directories. SHA256 of the
  four ~/.agents/skills SKILL.md files match ~/.config copies. Pre-existing
  unrelated pending source (love-tutor content profile) was left unapplied.
  Live teaching behaviour with the new format is unverified; restart
  OpenCode to load it.

## 2026-09-21T10:22:31+08:00 - Install jev-review MCP and require it for code review

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: opencode.json, AGENTS.md.tmpl, commands/selfmade/review.md,
  skills/jev-review/, and `~/.opencode-v2/xdg/config/opencode/opencode.json`
- Summary: Registered the `jev-review` local MCP server (tool `jev_review`,
  shown as `jev-review_jev_review`) in both the v1 and v2 OpenCode configs,
  installed its `jev-review` skill, and added an AGENTS.md rule plus a `/review`
  step so code-review tasks call `jev_review` for per-dimension quality scores.
- Important records:
  - Upstream: https://github.com/NiazMorshed2007/jev-review, cloned at commit
    `57690af54ef7d862c2483342c1e61c14dffcf727` into
    `~/.local/share/opencode/jev-review`. The committed `dist/server.js`
    bundle runs directly with Node 20+; no `npm install` is needed. Update with
    `git pull` in that directory.
  - The clone lives beside `office-mcp` under `~/.local/share/opencode/`,
    which `.chezmoiignore.tmpl` excludes on Windows, so it is deliberately
    unmanaged. Re-clone it on a new machine before the MCP entry can start.
  - `JEV_API_KEY` is referenced as `{env:JEV_API_KEY}` and is not stored in
    any managed file. The server starts and lists `jev_review` without the key;
    the key is only needed when the tool is called. The user will set it later.
  - `skills/jev-review/SKILL.md` is a verbatim copy of the upstream skill,
    normalized from CRLF to LF to match the repository convention.
  - Review context (task, diff, files) is sent to `https://api.typesafe.ai`;
    the AGENTS.md rule forbids sending secrets, `.env`, vendored, or unrelated
    content.
- Portability: The MCP `command` uses the same hard-coded
  `C:\Users\tc_tseng\...` form as the existing `office-mcp` entry; both
  `opencode.json` files are still plain (non-template) files. Convert to a
  template when a second machine or user is added.
- Chezmoi: Updated `dot_config/opencode/opencode.json`,
  `dot_config/opencode/AGENTS.md.tmpl`,
  `dot_config/opencode/commands/selfmade/review.md`,
  `dot_opencode-v2/xdg/config/opencode/opencode.json`; added
  `dot_config/opencode/skills/jev-review/SKILL.md`.
- Verification: Stdio probe of `dist/server.js` without `JEV_API_KEY` returned
  serverInfo `jev-review 0.1.1` and tools `[jev_review]`. Scoped
  `chezmoi apply` then `chezmoi status` is clean for all targets. Both rendered
  `opencode.json` files parse and point at an existing `server.js`; the v2
  junction exposes `skills/jev-review/SKILL.md` and the Jev section in
  `AGENTS.md`. The running OpenCode session registered the `jev-review` MCP
  server and skill. Touched source files are LF only. A live `jev_review`
  call is unverified until the key is set.

## 2026-09-21T00:00:00+08:00 - Install the TypeSafe agent skill manually

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: skills/typesafe-ai/
- Summary: Added the upstream `typesafe-ai` skill so OpenCode can load TypeSafe
  guidance for System One primitives, routing patterns, and API/SDK work.
- Important records:
  - Upstream ships this skill as a Claude Code plugin marketplace entry
    (`typesafe-ai/skills`) or via `npx skills add`. Neither targets OpenCode's
    `skills/<id>/SKILL.md` layout, so the skill was installed manually from
    `https://raw.githubusercontent.com/typesafe-ai/skills/main/skills/typesafe-ai/SKILL.md`.
  - The upstream frontmatter `license: MIT` key was dropped to match the
    name/description-only convention used by the other local skills. The MIT
    text is kept as `skills/typesafe-ai/LICENSE` for attribution.
  - The skill carries no reference files upstream; its body points at live
    `docs.typesafe.ai` Markdown pages, so updates mostly arrive through the docs
    rather than the file. Refresh the file by re-fetching the raw SKILL.md.
- Portability: No machine-specific paths. Markdown only, so it applies unchanged
  on every machine.
- Chezmoi: Added `dot_config/opencode/skills/typesafe-ai/SKILL.md` and `LICENSE`.
- Verification: Scoped `chezmoi apply` then `chezmoi status` for
  `~/.config/opencode/skills/typesafe-ai` is clean. Both files are visible
  through the v2 junction at
  `~/.opencode-v2/xdg/config/opencode/skills/typesafe-ai`, and the running
  OpenCode session registered the `typesafe-ai` skill.

## 2026-09-18T10:57:11+08:00 - Add knowledge scaffolding and bounded gap handling to Mentor

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: agent/selfmade/subagents/learning/Mentor.md
- Summary: Full-guidance mode now emits conditional prerequisite knowledge and a
  minimal teaching example, and a new bounded rule lets Mentor flag a
  comprehension gap once at a work boundary instead of interrupting active
  implementation.
- Important records:
  - Mentor referenced only LearningAgent and had no link to Facilitator or
    Deconstructor, so a user who never typed `/socratic` or `/feynman` never
    reached them. The gap was closed inside Mentor rather than by merging or
    auto-invoking those subagents.
  - Knowledge gaps and wrong mental models are handled separately. Saying "I do
    not know how" stays a knowledge gap and routes to full-guidance mode; only
    verified contradictions qualify as a comprehension gap.
  - TODO mode already produced prerequisite knowledge and a minimal teaching
    example, but full-guidance mode did not, so the user who needed the most
    explanation received the least. The new section reuses the TODO-mode
    condition and skips output when the concept was already explained or an
    in-project reference exists.
  - Comprehension-gap evidence is limited to two verifiable signals: stated
    intent contradicting workspace code, and the same wrong concept recurring
    within a ticket. Speculation must report `unknown` and stay at Level 0.
  - Detection is automatic but escalation requires consent. Level 1 is a single
    sentence plus a choice at a boundary, capped at once per
    `current_main_task`. Level 2 is at most two questions and never alters the
    task map. Nothing may interrupt active writing, running, or debugging.
  - Level 2 stays inline instead of delegating to Facilitator or Deconstructor,
    because Mentor is `mode: all` and is itself a subagent when routed by
    LearningAgent, where nested delegation is unreliable. Full verification is
    still handed back to the user through `/feynman` or `/socratic`.
- Portability: Prose-only agent instructions with no machine-specific paths.
- Chezmoi: Already managed; source updated and applied with scoped
  `chezmoi apply`.
- Verification: `git diff --stat` reports 46 insertions and 0 deletions, so no
  existing rule was modified or removed; the file remains pure LF with 169 line
  endings. Scoped `chezmoi status` for the target is clean after apply. The new
  instructions were not exercised in a live Mentor session.

## 2026-09-16T15:26:24+08:00 - Make communication guidance always-on

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: AGENTS.md.tmpl communication contract
- Summary: Added a compact always-on communication contract to global `AGENTS.md` so response quality does not depend on the model remembering to load a communication skill.
- Important records:
  - The contract applies the core `iso-24495-plain-language` and `asd-ste100` behaviors directly: answer first, clear structure, direct sentences, explicit procedure conditions and results, stable terminology, and preserved technical constraints.
  - `eli5-explainer` and `wait-what` remain conditional because forcing them on every response can add unnecessary analogies, headings, or recovery behavior.
  - The skills remain available as deeper references when their full method is needed; the configuration does not claim that a skill was loaded when it was not.
- Portability: The rule is rendered into the global `AGENTS.md` from the existing portable chezmoi template and uses skill names that are discovered from the user's global skills directories.
- Chezmoi: Updated the existing managed `dot_config/opencode/AGENTS.md.tmpl` and this managed changelog.
- Verification: Inspected the four communication skills, replaced the load-dependent routing with an always-on contract, and preserved LF line endings in the edited template.

## 2026-09-16T15:21:15+08:00 - Bridge Windows OpenCode auth path for Claude usage

- Status: Completed
- Machine: tc-tseng
- Platform: windows/x64
- Scope: run_once_before_windows_config_junctions.ps1.tmpl and Windows OpenCode auth path
- Summary: Added a Windows junction from `%APPDATA%/opencode` to `~/.local/share/opencode` so `opencode-claude-usage` can read OpenCode's auto-refreshing Anthropic OAuth credentials.
- Important records:
  - The existing real `%APPDATA%/opencode` directory was backed up as `opencode_backup_20260916_141424` before the junction was created.
  - Removed the User-level `CLAUDE_CODE_OAUTH_TOKEN` environment variable so the plugin uses the OpenCode OAuth credential instead of short-lived or manually managed token data.
  - The token value was not written to chezmoi or this changelog.
- Portability: The junction is created only by the Windows-specific chezmoi run-once script and uses `$env:USERPROFILE`, `$env:APPDATA`, and the existing `.local/share/opencode` layout.
- Chezmoi: Updated the existing managed junction script and this managed changelog.
- Verification: `chezmoi apply --verbose "$env:USERPROFILE/windows_config_junctions.ps1"` completed; `%APPDATA%/opencode` is a junction targeting `~/.local/share/opencode`, and `auth.json` is reachable through the junction. User-level `CLAUDE_CODE_OAUTH_TOKEN` is unset.

## 2026-09-15T20:49:04+08:00 - Update DCP, retune auto-compression, add model tier switcher

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: opencode.json, dcp.jsonc, config/model-tiers.json, scripts/oc-model.ps1
- Summary: Bumped the pinned DCP plugin from 3.1.14 to 3.1.15, retuned DCP
  auto-compression so turn nudges start much later and user messages are
  preserved, and added a one-command switcher that moves every agent tier
  between the OpenAI and Anthropic subscriptions.
- Important records:
  - DCP is pinned by version in the plugin list, so `autoUpdate` never upgraded
    it. 3.1.15 fixes Windows `protectedFilePatterns`, the stuck-mode bug after
    manual compression, installation on recent OpenCode 1 builds, and the
    injected `mXXXX</parameter>` message suffix.
  - Frequent compression came from the turn-nudge path in DCP's nudge injector:
    once context passes `minContextLimit`, every user turn schedules a nudge and
    that path ignores `nudgeFrequency`. Absolute 50000/100000 thresholds were
    only 25%/50% of a 200K window, so the nudges began very early.
  - Thresholds are now percentages (`minContextLimit` 60%, `maxContextLimit`
    80%) so they scale per model. `turnProtection` is enabled (4 turns) and
    `protectUserMessages` is true, keeping recent turns and user intent intact.
    Automatic compression stays on; manual mode was deliberately not used.
  - `config/model-tiers.json` is the single tier registry: T1 deep reasoning and
    global default, T2 general work, T3 implementation. Each tier lists the
    OpenAI model, the Anthropic model, and the agents that belong to it. The
    tier membership matches the existing `fallback.json` grouping.
  - `scripts/oc-model.ps1` rewrites `opencode.json` (global default plus agent
    block), the `model:` frontmatter in `agent/**/*.md`, each agent entry in
    `fallback.json`, and the `active` field in the registry. Switching also
    flips the failover order so the inactive provider is tried first on error.
  - The switcher replaces any known model of a tier, not only the recorded
    active one, so repeated or interrupted runs converge to the same result.
    `-Tier` allows mixed setups; `-NoApply` skips deployment.
- Portability: The script resolves the source root through
  `chezmoi source-path ~/.config/opencode` instead of hard-coded paths, uses
  forward slashes, and writes LF without BOM to match the repository
  `* text=auto eol=lf` rule. It requires PowerShell 7 and chezmoi on PATH.
- Chezmoi: opencode.json and dcp.jsonc updated in source; model-tiers.json and
  oc-model.ps1 added; all four applied with scoped `chezmoi apply`.
- Verification: `oc-model.ps1 status` reports `Active provider: openai`; a
  full `anthropic` then `openai` round trip with `-NoApply` returned all six
  affected files to their original SHA256 values; a `-Tier T3` switch produced
  the `mixed (anthropic + openai)` status and reverted cleanly. Scoped
  `chezmoi status` for the four targets is clean after apply, and the applied
  `dcp.jsonc` and `opencode.json` show the new values. OpenCode was not
  restarted, so the new plugin version and settings are not yet exercised at
  runtime.

## 2026-09-15T10:02:54+08:00 - Package Love Tutor skill profile

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config/external-assets.json`, `config/assets/skills/`, `config/assets/love-tutor.md`
- Summary: Added the project-scoped `love-tutor` profile and a seven-skill copy-template bundle for one-command installation.
- Important records:
  - Preserved skill payloads, references, tools, licenses and example profiles; excluded Git metadata, caches and platform metadata.
  - Existing project skill folders remain independent; the installer retains its unmanaged-path overwrite protection.
  - The source summaries library, project AGENTS.md and Python dependency installation are outside this bundle.
- Portability: Catalog sources use home-relative paths; installation targets use project-relative paths.
- Chezmoi: Added asset snapshots and documentation in source state; updated the managed catalog for scoped deployment.
- Verification: Inspected existing copy-template installation behavior and source changes; catalog uses consistent LF. Functional installation testing was not requested.

## 2026-08-21T21:26:29+08:00 - Initialize management scope

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `.`
- Summary: Added a dedicated marker and changelog for OpenCode configuration and managed extensions.
- Important records:
  - The nearest ancestor marker owns future records; nested markers take precedence.
  - Secrets, runtime state, caches, and generated dependency directories remain excluded.
- Portability: Marker metadata contains no host-specific paths; the machine name is audit metadata only.
- Chezmoi: Added and managed as `dot_chezmanga/CHANGELOG.md`.
- Verification: `chezmoi source-path` resolved the target, scoped apply created it, and scoped diff was empty.

## 2026-08-21T21:40:51+08:00 - Add selective chezmoi management workflow

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `AGENTS.md.tmpl`, `skills/chezmoi-management/SKILL.md`
- Summary: Added a dedicated workflow for detecting marked scopes, selecting appropriate files, preserving portability, and recording functional changes.
- Important records:
  - OpenCode now checks target `.chezmanga/` and source `dot_chezmanga/` ancestors before changing configuration, themes, scripts, or deployment assets.
  - The workflow defaults to scoped operations and does not treat every descendant of a marker as automatically approved for management.
- Portability: The workflow prefers relative paths, environment variables, and chezmoi templates or data over machine-specific absolute paths.
- Chezmoi: Updated the source template and added the skill under the OpenCode-managed scope.
- Verification: Source and runtime files matched after scoped apply; skill frontmatter, LF line endings, and scoped chezmoi diff were validated.

## 2026-08-21T22:02:53+08:00 - Reduce routine task overhead

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `AGENTS.md.tmpl`, `skills/chezmoi-management/SKILL.md`
- Summary: Limited routine validation and line-ending checks to the smallest relevant scope and added a fast path for ordinary edits to existing managed files.
- Important records:
  - Code and behavior validation now runs once after the task's final edit instead of after every intermediate edit.
  - Routine managed-file edits no longer require Git status, repository-wide diff, candidate inventory, secret scanning, or portability analysis.
  - The full workflow remains required for new files, generated or binary assets, sensitive or machine-specific content, conflicts, audits, and commit or push requests.
- Portability: No platform behavior changed; the lighter workflow still preserves scoped source-to-target synchronization.
- Chezmoi: Updated the managed OpenCode instructions and skill, then applied both exact targets.
- Verification: Runtime content matched source after scoped apply, scoped status was clean, and the two manually edited configuration files remained LF-only.

## 2026-08-26T14:01:45+08:00 - Bound adversarial review workflow

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `commands/selfmade/adv-review.md`, `agent/selfmade/subagents/adversarial/*.md`, `config/assets/commands/adversarial-review/adv-review.md`, `config/assets/agents/adversarial-review/*.md`, `config/assets/overlays/oh-my-opencode-slim/orchestrator/adversarial-plan-review.md`
- Summary: Replaced majority-vote and automatic re-review behavior with immutable review contracts, fixed call budgets, evidence-based decisions, and explicit terminal states.
- Important records:
  - Reviewer output now separates blockers, qualifiers, and out-of-scope objections and records evidence strength.
  - Decisive new facts require independent orchestrator verification; reviewer votes alone do not establish truth.
  - Reviews stop after one round by default. Revised claims require version 2 or a new review ID, an explicit decision, and remain within one optional extra review.
  - Reviewer failures degrade coverage or produce an inconclusive result according to the number of effective responses.
- Portability: Prompts contain no machine-specific paths or runtime assumptions.
- Chezmoi: Updated nine existing managed source files and applied only their exact runtime targets.
- Verification: `git diff --check` passed; deprecated majority-vote and automatic-loop rules were absent; all six reviewer definitions exposed the four verdicts; edited files were LF-only; scoped dry-run, apply, and status completed with source and runtime synchronized.

## 2026-08-26T14:30:00+08:00 - Replace OpenCode notifier with kdco/notify

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`, `kdco-notify.json`, `plugins/notify*`, `plugins/kdco-primitives/*`, `package.json`, `package-lock.json`
- Summary: Replaced the managed notifier source with the KDCO file-based plugin, configured parent-session-only notifications, and pinned its runtime dependencies.
- Important records:
  - Preserved runtime `autoupdate: true` and `default_agent: plan` by synchronizing them into source before replacement.
  - Removed `@mohak34/opencode-notifier` from the config and stopped managing `opencode-notifier.json`; `opencode-notifier-state.json` remains unmanaged runtime state.
  - Runtime dependencies are installed locally with lifecycle scripts disabled; `node_modules` remains unmanaged.
- Portability: No Windows-specific sound override is configured; KDCO defaults handle platform notification delivery.
- Chezmoi: Added and applied the source-managed plugin, configuration, and package files; removed the obsolete managed notifier configuration.
- Verification: Scoped apply succeeded; all 15 runtime plugin files exist; `node-notifier@10.0.1` and `detect-terminal@2.0.0` resolve at depth 0; Bun imported `plugins/notify.ts`; source and runtime package locks match; `git diff --check` passed.

## 2026-08-26T14:54:19+08:00 - Remove legacy notifier remnants

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode-notifier-state.json`, `opencode-test-no-pty.json`
- Summary: Removed the legacy notifier runtime state and the final obsolete plugin reference from a source-only test configuration.
- Important records:
  - Historical changelog references remain as audit records and do not load or install the old plugin.
  - The KDCO notification plugin and `kdco-notify.json` remain unchanged.
- Portability: Removed only obsolete runtime state and a package reference; no machine-specific configuration was added.
- Chezmoi: Updated the source-only test configuration and removed an unmanaged runtime state file.
- Verification: No legacy notifier files, configuration references, or installed top-level dependency remain; edited files are LF-only and `git diff --check` passed.

## 2026-08-26T14:57:58+08:00 - Fix Windows notification identity

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `plugins/notify/backend.ts`
- Summary: Assigned KDCO notifications to the registered OpenCode Windows App ID so SnoreToast no longer reports `DisabledForApplication` into the terminal UI.
- Important records:
  - Windows notifications use the registered `ai.opencode.desktop` App ID.
  - Other platforms retain the upstream KDCO notification options.
- Portability: The App ID is added only on Windows; it matches the OpenCode Start Menu registration on this machine.
- Chezmoi: Updated the managed KDCO notification backend and applied the exact runtime target.
- Verification: A live `node-notifier` toast with the App ID completed without an error; the runtime option builder emits the App ID; scoped chezmoi status and diff are clean.

## 2026-08-26T20:00:06+08:00 - Prefer forward slashes in Windows paths

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `AGENTS.md.tmpl`
- Summary: Added a global instruction to prefer forward slashes in Windows command and configuration path examples.
- Important records:
  - Backslashes remain available when a tool explicitly requires Windows-native separators.
- Portability: The rule improves cross-platform readability without changing tool-specific path requirements.
- Chezmoi: Updated the managed global instruction template and applied its exact runtime target.
- Verification: The rendered global `AGENTS.md` contains the new rule and scoped chezmoi status is clean.

## 2026-08-28T13:46:35+08:00 - Add ASCII explanation guidance

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `AGENTS.md.tmpl`
- Summary: Added a global instruction to use ASCII diagrams when they improve concept explanations.
- Important records:
  - ASCII visualization is expected for useful relationships, flows, and structures rather than as decoration.
- Portability: The instruction uses plain text and has no platform-specific dependency.
- Chezmoi: Updated the managed global instruction template and applied its exact runtime target.
- Verification: The rendered global `AGENTS.md` contains the new rule, scoped status is clean, `git diff --check` passed, and the edited template is LF-only.

## 2026-08-28T13:59:45+08:00 - Add architecture diagram assets

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config/external-assets.json`, `config/skills-registry.md`
- Summary: Added Diagram Design and Archify to the optional project-local `design` asset profile.
- Important records:
  - Diagram Design is pinned to `cathrynlavery/diagram-design` commit `ac490fd1ac4b4014100f93e729cb4ad198700bd4`.
  - Archify is pinned to `tt-a1i/archify` commit `49a7821d194a70c531219f48fd0d6a08ba9ba9d7`.
  - Both assets remain explicit project selections and are not part of the global `core` profile.
- Portability: Both assets use repository URLs and immutable revisions without machine-specific paths.
- Chezmoi: Updated two existing managed source files and applied only their exact runtime targets.
- Verification: Asset catalog `doctor` returned `valid: true` with no errors or drift; rendered catalog and registry contain both pinned assets.

## 2026-09-04T13:52:27+08:00 - Add code understanding assets

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config/external-assets.json`, `scripts/opencode-assets.ps1`, `config/skills-registry.md`, `commands/selfmade/assets.md`
- Summary: Added pinned Graphify and Serena assets to the project-local `understand` profile and added recommendation metadata to asset discovery views.
- Important records:
  - Graphify is the recommended first-pass repository map; its pinned upstream skill can require a future OpenCode compatibility overlay for the complete semantic subagent pipeline.
  - Serena is a second-stage symbol-level MCP, not a skill, and requires `uv`; the manager merges only `mcp.serena` into project `.opencode/opencode.json`.
  - The new `opencode-mcp` channel refuses unmanaged overwrites and refuses removal after config drift, while preserving unrelated configuration and lock ownership.
- Portability: Both upstream sources use immutable revisions; Serena starts through `uvx` with IDE context and discovers the project from the current working directory.
- Chezmoi: Updated five existing managed source files and applied only their exact runtime targets.
- Verification: PowerShell parsing, JSON parsing, catalog `doctor` and `plan`, LF checks, and `git diff --check` passed; isolated Serena apply/status/remove, unmanaged-conflict, and drift-protection scenarios preserved unrelated project configuration.

## 2026-09-04T14:15:26+08:00 - Add message routing commands

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `commands/message-steer.md`, `commands/message-next.md`, `commands/message-new.md`
- Summary: Added explicitly named slash commands that mark incoming instructions as active-task steering, a dependent follow-up, or an independent deliverable.
- Important records:
  - `/message-new` marks an independent message but does not override or reproduce the built-in `/new` session command.
  - The commands inject routing instructions only; they do not add a durable scheduler or create a new TUI session.
- Portability: The command names and prompts contain no machine-specific assumptions.
- Chezmoi: Added three managed command files and applied their exact runtime targets.
- Verification: OpenCode loaded all three commands, scoped chezmoi status was clean, and the command files remained LF-only.

## 2026-09-04T15:00:28+08:00 - Repair persistent project memory

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`, `opencode-mem.jsonc`, `plugins/opencode-mem/package.json`, `run_onchange_after_build-opencode-mem.ps1.tmpl`
- Summary: Replaced the broken cached npm memory plugin with the managed local fork, made its build portable on Windows, and enabled conservative project-context capture and recall.
- Important records:
  - The cached `opencode-mem` 2.19.4 installation could not load `@huggingface/transformers` because its exported ESM file was absent; the local fork uses the working `@xenova/transformers` backend.
  - Recall remains project-scoped, injects at most three memories on the first message, and restores at most five after compaction.
  - Idle auto-capture uses the authenticated GitHub Copilot `gemini-3.5-flash` model; learned user profiles remain excluded from automatic injection.
  - Generated dependencies and `dist/` remain unmanaged. A Windows `run_onchange` script installs the locked dependencies without lifecycle scripts and rebuilds the plugin when its deployment revision changes.
- Portability: The OpenCode config uses a home-relative plugin path; the deployment script is Windows-conditional and derives the target from `USERPROFILE`.
- Chezmoi: Updated three managed configuration/source files, added one managed deployment script, and applied the exact runtime targets.
- Verification: The build and TypeScript check passed; dependency-boundary tests passed; local embedding produced a finite 768-dimensional vector; memory add, project search, and delete passed; a second directory returned zero project results and one all-projects result for the same sentinel; OpenCode resolved the local plugin file without reporting a plugin-load error.

## 2026-09-04T16:36:53+08:00 - Resume active task after steering

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `commands/message-steer.md`
- Summary: Required steering work to return to the original active task and continue it through verification and completion.
- Important records:
  - A steering message cannot silently replace, cancel, or abandon the original task.
  - Only an explicit user instruction can cancel or replace the original task.
- Portability: The prompt contains no machine-specific paths or platform assumptions.
- Chezmoi: Updated the managed command source and applied its exact runtime target.
- Verification: OpenCode loaded the updated command, scoped chezmoi status was clean, and the command remained LF-only.

## 2026-09-07T00:17:13+08:00 - Fix empty Overlay selection

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `scripts/opencode-assets.ps1`
- Summary: Kept the TUI Overlay candidates as an array when the selected asset has no matching Overlay.
- Important records:
  - PowerShell pipeline unrolling previously converted an empty conditional result to `$null`, causing `.Count` to fail under strict mode.
- Portability: The fix uses standard PowerShell array-subexpression behavior without machine-specific values.
- Chezmoi: Updated the managed script source and applied only its exact runtime target.
- Verification: PowerShell syntax parsing passed; asset catalog `doctor` returned `valid: true` with no errors or drift; the `human-skill-tree` zero-Overlay case returned a count of zero; source and runtime scripts remained LF-only.

## 2026-09-07T00:47:56+08:00 - Hide non-applicable assets

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `scripts/opencode-assets.ps1`
- Summary: Removed provenance-only assets and their empty Profiles from the TUI installation choices while preserving catalog visibility and execution safeguards.
- Important records:
  - `human-skill-tree` remains a provenance record with no pinned revision and cannot be applied.
- Portability: The filter uses catalog metadata and contains no machine-specific paths.
- Chezmoi: Updated the existing managed script source and applied only the script and changelog targets.
- Verification: PowerShell syntax parsing passed; catalog `doctor` remained valid with the provenance warning; a simulated TUI session excluded `human-skill-tree` and the empty `education` Profile.

## 2026-09-07T10:24:02+08:00 - Set GPT-6 as the default model

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`, `agent/selfmade/fable-agent.md`
- Summary: Changed the global default and every explicit agent model override to the non-Fast GPT-6 model.
- Important records:
  - OpenCode exposes the requested model as `openai/gpt-6-astra`; `openai/gpt-6-astra-fast` remains unused.
  - Embedding, memory, and fallback model settings serve separate purposes and remain unchanged.
- Portability: The provider/model ID is machine-neutral; each machine still requires access to the configured OpenAI provider.
- Chezmoi: Updated the existing managed source files and applied only their exact runtime targets.
- Verification: `opencode models openai` listed `openai/gpt-6-astra`; runtime configuration matched source after scoped apply; all explicit default agent models used the non-Fast GPT-6 ID; edited files remained LF-only.

## 2026-09-07T10:36:54+08:00 - Add OpenAI subscription usage display

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`, `tui.json`, `package.json`, `package-lock.json`, `plugins/openai-usage.ts`, `plugins/openai-usage-tui.ts`
- Summary: Added a pinned plugin that fetches ChatGPT subscription usage and displays the remaining quota in the OpenCode TUI sidebar and command palette.
- Important records:
  - `@a-r-m-i-n/opencode-openai-usage` is pinned at 0.1.5; it reads the local OpenAI OAuth session and calls the undocumented `https://chatgpt.com/backend-api/wham/usage` endpoint, which can change without notice.
  - The plugin's cache contains the OpenAI account email and ID and remains unmanaged under OpenCode runtime storage.
  - Local wrappers correct the plugin's Windows state-directory lookup without changing the process environment permanently.
  - OpenTUI peer dependencies are pinned. This machine's user-level npm configuration forces `os=linux`, so runtime installation used explicit `--os=win32 --cpu=x64` overrides without modifying `.npmrc`.
- Portability: The lockfile retains OpenTUI optional binaries for all supported platforms; installations must select the actual host OS and architecture rather than a conflicting npm `os` override.
- Chezmoi: Added two managed wrapper plugins and updated the existing managed configuration and package files, then applied only their exact runtime targets.
- Verification: The server wrapper fetched live usage with no error; the TUI wrapper registered its sidebar slot, commands, nine event handlers, and cleanup callbacks; OpenTUI imports succeeded; `opencode debug config` passed; npm audit reported no high or critical findings, with four low findings in the new TUI dependency chain and two unrelated moderate findings in the existing notifier chain.

## 2026-09-07T11:34:59+08:00 - Route subagents by workload

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`, `agent/selfmade/subagents/CodeInvestigator.md`, `agent/selfmade/subagents/Implementer.md`
- Summary: Assigned different OpenAI models and variants to investigation, learning, general implementation, and plan-execution workloads.
- Important records:
  - `plan`, `CodeInvestigator`, `Skeptic`, and `RedTeam` use `openai/gpt-6-astra` with its default variant for difficult diagnosis, planning, and adversarial review.
  - `general`, `explore`, the learning agents, and `Simplifier` use `openai/gpt-5.6-sol-fast` with `variant: high`.
  - `Implementer` uses `openai/gpt-5.6-luna` with `variant: xhigh` and is limited by its description to complete, explicit implementation plans.
- Portability: Agent definitions contain provider model IDs only and no machine-specific paths; each machine still requires access to the configured OpenAI provider.
- Chezmoi: Updated the managed OpenCode config, added two managed subagent definitions, and applied only their exact runtime targets.
- Verification: `opencode debug config` parsed the merged configuration and showed the intended model and variant assignments; `opencode agent list` discovered both new agents; scoped chezmoi status was clean after apply; `git diff --check` passed.

## 2026-09-07T20:05:12+08:00 - Enable reviewed Human Skill Tree installation

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `config/external-assets.json`, `config/assets/skills/human-skill-tree-frontmatter.json`, `scripts/opencode-assets.ps1`
- Summary: Made the 34 top-level Human Skill Tree skills installable from a pinned upstream revision by adding the OpenCode frontmatter that upstream omits.
- Important records:
  - The bundle is pinned to commit `be589ddd04c945cd64642702ed7f6cfbd2466e03`; skill names are enumerated instead of using wildcard ownership discovery.
  - Installation adapts only temporary checkout copies. Installed skill bodies remain byte-equivalent to upstream after the managed frontmatter is removed.
  - Review caveats remain for deployment commands, incomplete Supabase RLS examples, learner-data handling, professional advice, emergency precedence, and cross-cultural compliance guidance.
  - The upstream root license offers `skills/` under AGPL-3.0 or MIT but omits the full MIT grant text; preserve upstream license provenance before redistribution.
- Portability: The catalog uses a public repository, immutable revision, home-relative metadata path, and project-relative skill destinations without host-specific paths.
- Chezmoi: Added the frontmatter metadata file and updated the managed catalog and installer before applying only those runtime targets and this changelog.
- Verification: PowerShell parsing and catalog `doctor` passed; an isolated project installed and locked all 34 skills, reported no drift, preserved every upstream body, removed all 34 skills cleanly, and all edited configuration files remained LF-only.

## 2026-09-07T21:13:56+08:00 - Replace broken NotebookLM MCP package

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: windows/x64
- Scope: `opencode.json`
- Summary: Replaced `notebooklm-mcp@latest` with the maintained Gemini Notebook fork that supports Google's `notebook.google.com` domain.
- Important records:
  - The previous `notebooklm-mcp@2.0.0` release only recognized `notebooklm.google.com`, so successful Google sign-in timed out and remained unauthenticated after the July 2026 product rebrand.
  - `@charlie.act7/gemini-notebook-mcp` preserves the existing browser-driven authentication, notebook library, question, citation, and session workflows.
  - The package is pinned to `2.3.11` so an unreviewed future release cannot silently change the MCP behavior.
- Portability: The npm package command and version are machine-neutral; authentication profiles and cookies remain unmanaged runtime state.
- Chezmoi: Updated the existing managed OpenCode configuration and applied only its runtime target.
- Verification: Node.js satisfies the package requirement; the rendered OpenCode configuration matches source and keeps the expected MCP command shape.

## 2026-09-08T16:53:56+08:00 - Add dependency-aware verification scheduling

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `config/external-assets.json`, `config/assets/overlays/oh-my-opencode-slim/orchestrator/*.md`, external project `.opencode/assets*.json` and `orchestrator_append.md`
- Summary: Added and deployed an OMOS Orchestrator append that schedules validation from actual writer and artifact dependencies instead of file ownership alone.
- Important records:
  - Disjoint writers may still feed the same validation; checks wait for every writer or artifact producer whose output they consume unless the check is proven isolated.
  - Local success is reported only for its completed scope and does not become an integrated pass without the required combined-output check.
  - The existing generic Overlay generator emits the selected source as `.opencode/oh-my-opencode-slim/orchestrator_append.md`; no deployment script change was necessary.
  - The GSS project append moved from unowned legacy content to hash-protected Overlay output while preserving its Explorer, MVP-first, and Fast Path instructions.
- Portability: The prompt and catalog use home-relative source paths and project-relative output paths with no machine-specific assumptions.
- Chezmoi: Added the managed Overlay sources and updated the managed asset catalog, then applied only those exact user-config targets; external project deployment metadata remains outside chezmoi.
- Verification: Catalog JSON parsing and asset `doctor` passed; overlay-only apply returned `applied: []`, generated all three selected sections with source hashes, and preserved the existing plugin configuration; subsequent project status reported the pre-existing plugin and all three Overlays as installed without drift.

## 2026-09-09T10:05:23+08:00 - Show separate OpenAI quota groups

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lib/openai-usage-groups.mjs`, `plugins/openai-usage.ts`, `plugins/openai-usage-tui.ts`, `tests/openai-usage-groups.test.mjs`
- Summary: Display general and additional model quotas as separate groups in the upstream sidebar and usage dialog.
- Important records:
  - A live response contained only a weekly general window; Spark had independent five-hour and weekly windows, and gpt-reserve had its own weekly window. Missing general five-hour data is not evidence of unlimited usage.
  - The upstream 0.1.5 package remains unchanged. A version- and anchor-checked in-memory adapter extends its parsing, cache normalization, summary, and sidebar without extra requests or a copied plugin implementation.
  - The existing Windows state-path wrappers and upstream refresh lifecycle remain in use. Malformed optional windows are omitted; failed refreshes retain cached groups and show a stale warning in the sidebar.
  - Upgrading the pinned upstream package requires reviewing the adapter. No credentials, raw responses, or generated dependency files were added to source control.
- Portability: Module URLs resolve from the installed package; the existing home-relative Windows correction is preserved. Edited source files use LF.
- Chezmoi: Added the adapter and focused tests, updated both managed wrappers, and applied only the exact targets under the existing opencode marker.
- Verification: Three `node --test tests/openai-usage-groups.test.mjs` tests passed, covering group separation, cache round trips, legacy caches, absent/malformed windows, errors, sidebar rendering with stubs, and patch drift. Bun loaded the adapted TUI module. A live read-only request through the adapted parser returned general 7d, Spark 5h/7d, and gpt-reserve 7d. Actual terminal layout remains to be checked after restarting OpenCode.

## 2026-09-09T11:43:05+08:00 - Isolate Slim skills and Fable commands

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: Fable command payloads, agent and commands, `AGENTS.md`, ownership and registry documentation, `config/external-assets.json`, `scripts/opencode-assets.ps1`, `tests/opencode-assets-slim8.fixture.ps1`
- Summary: Moved Fable out of skill discovery and made the eight Slim bundled skills project-local through Asset Manager installation.
- Important records: Fable payloads now live under `config/assets/fable/` without `SKILL.md` entrypoints. Only explicit `/selfmade/fable`, `/fable-method`, `/fable-loop`, or `/fable-judge` commands authorize reading them; native skill grants were removed.
- Important records: Slim installation records project skill paths and hashes, refuses drift on update/removal, and establishes upstream `deleted` tombstones before adding the plugin. Existing global copies were backed up and removed; the upstream manifest must remain to prevent global recreation.
- Important records: Runtime backups are outside discovery roots at `~/.local/state/opencode/slim8-skills-isolation-backups/20260909T034251880Z-cd9cdbcb8fc248f0bc9655cbb3c9adc5` and `~/.local/state/opencode/fable-command-only-backup-20260909`. Existing application projects were not scanned or reinstalled; they need a scoped asset reapply to receive local skills.
- Portability: Project-relative skill destinations and home-relative payload/state paths; Slim upstream remains pinned to 2.2.10. Manually edited code/configuration files use LF.
- Chezmoi: Updated source first and applied exact runtime targets with run scripts excluded. Backups and upstream runtime manifest remain local state, not managed source.
- Verification: One isolated Slim fixture passed for migration, backup, tombstones, project installation, hashes, drift, removal and restore. Static Fable routing checks and edited-file line-ending checks passed. Actual global migration completed for all eight unchanged managed copies. No full suite, build, Fable workflow or application-project installation was run. Live discovery requires restarting OpenCode and has not been observed in this running session.

## 2026-09-09T15:48:27+08:00 - Bound autonomous work by user scope

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `AGENTS.md`, `agent/selfmade/subagents/Implementer.md`, `skills/chezmoi-management/SKILL.md`
- Summary: Replaced automatic validation with user-authorized verification and scope-based autonomy. Necessary edits and deployment proceed without per-command approval; extra checks, delegation and review require the corresponding user request.
- Important records: Removed conflicting unconditional verification instructions from Implementer and the chezmoi workflow. Retained existing auto-mode permissions and explicit command workflows. These are prompt constraints, not a new enforcement mechanism.
- Portability: Prompt-only changes; retained the existing source-directory template.
- Chezmoi: Updated managed source and applied only the three runtime prompt targets with scripts excluded; changelog included in scoped synchronization.
- Verification: No tests, builds, installations or review agents were run. Runtime behavior under the revised prompts remains unverified and requires restarting OpenCode.

## 2026-09-09T16:21:11+08:00 - Preserve host runtime for OpenAI usage sidebar

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `lib/openai-usage-groups.mjs`
- Summary: Resolve TUI imports of OpenTUI and Solid to host runtime module IDs instead of local package file URLs, so the adapted sidebar can share the host renderer and reactive context.
- Important records: Data URL imports bypass host source rewriting. Use `runtimeModuleIdForSpecifier` for the four supported TUI runtime specifiers; retain absolute resolution for other imports and the server entry. Preserve additional quota groups.
- Portability: Uses runtime module IDs without machine-specific paths; requires OpenCode's OpenTUI runtime support.
- Chezmoi: Updated the existing managed source and applied the exact runtime target with scripts excluded.
- Verification: Pre-fix isolated diagnosis showed normal file imports use the host module, the previous adapter bypasses it, and explicit runtime IDs use it. No post-edit functional tests were run. Actual sidebar display requires restarting OpenCode and remains unverified.

## 2026-09-11T14:45:48+08:00 - Enable opencode-claude-usage plugin

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`
- Summary: Added the `opencode-claude-usage` npm plugin so the OpenCode TUI sidebar can display Claude account usage statistics.
- Important records:
  - Plugin spec pinned without a version tag; Bun installs the latest published version at startup.
- Portability: The plugin is resolved through npm and contains no machine-specific paths.
- Chezmoi: Updated `dot_config/opencode/opencode.json` scoped to this change.
- Verification: Scoped `chezmoi status` and `chezmoi diff` confirmed only this plugin entry changed; rendered target inspected after apply.

## 2026-09-11T14:58:30+08:00 - Move opencode-claude-usage to TUI config

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `tui.json`, `opencode.json`
- Summary: opencode-claude-usage is a TUI sidebar plugin and belongs in `tui.json` `plugin` array pairs; removed the mistakenly added entry from `opencode.json`.
- Important records:
  - On Windows, the plugin only supports OAuth-based fetch (env `CLAUDE_CODE_OAUTH_TOKEN` or `~/.claude/.credentials.json` or OpenCode `auth.json`); CLI probe and browser cookies are macOS/Linux only per upstream README.
- Portability: Same as before; no machine-specific paths introduced.
- Chezmoi: Updated `dot_config/opencode/tui.json` and reverted the `opencode.json` addition.
- Verification: Scoped `chezmoi apply` succeeded and rendered targets match source state.
## 2026-09-12T03:38:58+08:00 - Remove empty Fable skill directories

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `skills/fable-judge`, `skills/fable-loop`, `skills/fable-method`
- Summary: Deleted the empty source directories left behind when the Fable payloads moved to `config/assets/fable/`, so chezmoi no longer recreates unused skill folders in the runtime tree.
- Important records:
  - Git does not track empty directories, so the earlier rename commit looked complete while `chezmoi status` still reported `DA` for these paths.
  - The Fable content itself is unchanged and remains command-only under `config/assets/fable/`.
- Portability: Directory removal only; no machine-specific paths involved.
- Chezmoi: Removed `dot_config/opencode/skills/fable-judge`, `fable-loop`, and `fable-method` from the source state.
- Verification: `chezmoi status` no longer lists any `fable-*` entry.

## 2026-09-14T14:25:34+08:00 - Configure tiered automatic model fallback

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`, `fallback.json`
- Summary: Registered `opencode-auto-fallback@0.4.59` and configured cross-provider fallback pairs for T1 heavy reasoning, T2 light reasoning, and T3 implementation.
- Important records:
  - Removed the commented legacy fallback plugin registration; its old configuration and installed package are retained but inactive.
  - Explicit agent chains and an empty default fallback pool prevent T2/T3 failures from escalating into T1. New agents require an explicit chain.
  - T1 pairs gpt-6-astra with claude-fable-5-1; T2 pairs gpt-5.6-sol-fast with claude-opus-5; T3 pairs gpt-5.6-luna with claude-sonnet-5.
  - Removed eight T2 high variants. Implementer xhigh remains pending a separate decision.
  - Automatic updates and large-context switching are disabled; cooldown is 60 seconds, maxRetries is 2, and logging is enabled.
- Portability: Provider/model IDs and configuration are machine-neutral; no new absolute paths or credentials.
- Chezmoi: Updated configuration source, added managed fallback.json, and applied only the intended targets with scripts excluded.
- Verification: Scoped apply succeeded and configuration status is clean. Both edited JSON files use LF. Plugin loading and live subscription-error recovery have not been tested; restart OpenCode to load the plugin.

## 2026-09-15T18:09:43+08:00 - Enable built-in LSP servers

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json`
- Summary: Added the top-level `"lsp": true` option so OpenCode starts its built-in language servers on demand.
- Important records:
  - OpenCode disables LSP when the top-level `lsp` option is omitted. The existing `permission.lsp: "allow"` only authorizes the LSP tool and does not start any server.
  - Servers start only when a matching file extension is opened and the language requirement is met, for example a project `typescript` dependency, a `pyright` dependency, or an available `go` command.
  - Some servers download automatically. `OPENCODE_DISABLE_LSP_DOWNLOAD=true` disables that download.
  - The apply also delivered the previously unapplied NotebookLM MCP change to the runtime, replacing `notebooklm-mcp@latest` with `@charlie.act7/gemini-notebook-mcp@2.3.11`. The user chose the chezmoi source as authoritative.
- Portability: The boolean option is machine-neutral and adds no absolute paths.
- Chezmoi: Updated the existing managed OpenCode configuration and applied only its runtime target.
- Verification: Scoped `chezmoi diff` showed the intended change, `chezmoi apply` succeeded, scoped `chezmoi status` was clean, and both source and runtime files remained LF-only. Language-server startup was not tested; restart OpenCode to load the new configuration.

## 2026-09-17T15:12:00+08:00 - Remove the undocumented remove-tag.js plugin

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `plugins/remove-tag.js`, `.chezmoiremove` in the chezmoi source root
- Summary: Deleted a 27-line plugin that rewrote the assistant identity line in the
  system prompt. It is no longer loaded by OpenCode v1 and will not be carried into v2.
- Important records:
  - The file was created 2026-02-04, entered chezmoi on 2026-07-14, and had no
    changelog entry, so its origin could not be established. Its content matches a
    community snippet that strips "the best coding agent on the planet" from the
    system prompt.
  - It was never listed in `opencode.json` or `tui.json`. `opencode debug config`
    showed OpenCode v1 loading it through directory discovery of top-level files in
    `plugins/`, alongside `notify.ts` and `openai-usage-tui.ts`, for 16 resolved
    plugins in total.
  - It used `experimental.chat.system.transform`, a v1 hook marked experimental. The
    v2 equivalent is `ctx.session.hook("context")`, so a port would have to be
    rewritten rather than copied.
  - `.chezmoiremove` now carries the target so other machines drop it on the next apply.
- Portability: The removal is machine-neutral and adds no absolute paths.
- Chezmoi: Ran `chezmoi forget` on the target, deleted the runtime file, and recorded
  the target in `.chezmoiremove`.
- Verification: `chezmoi source-path` reports the target as not managed, the runtime
  file is gone, and `plugins/` now holds only `notify.ts`, `openai-usage.ts`, and
  `openai-usage-tui.ts`. Restart OpenCode to drop the plugin from the running server.

## 2026-09-18T14:58:44+08:00 - Realign agents, commands, and skills with three months of session evidence

- Status: Completed
- Machine: tc-tseng
- Platform: Windows x64
- Scope: gent/selfmade/**, commands/selfmade/**, skills/change-verification,
  config/assets/skills/implementation-understanding-tutor,
  config/assets/skills/copywriting, config/assets/skills/copy-editing,
  config/external-assets.json, config/skills-registry.md, .chezmoiremove
- Summary: Reviewed 581 OpenCode sessions (2026-06-18 to 2026-09-18) for user
  corrections and rewrote the definitions whose defaults contradicted them.
  Mentor now delivers complete guidance by default (TODO scaffolding is opt-in),
  uses the agreed 要做什麼/為什麼做/怎麼做 bundle with [新增]/[修改]/[刪除],
  line ranges, and paste-ready code, and no longer runs the understanding-gap
  questioning. Navigator, Facilitator, and Deconstructor lost their theory
  sections and keep only operational rules. Skeptic, RedTeam, and Simplifier
  must classify requirements outside the contract as OUT_OF_SCOPE and may not
  propose new mechanisms. LearningAgent may run read-only git so it can read
  diffs itself. /adv-review caps its report at three expanded blockers.
  /mr ignores uncommitted files. /linear-plan and /linear-review treat
  project-level deliver-*/develop-* skills as optional. /worklog writes Jira
  output to ~/Documents/jira/<range>.md with values only.
  implementation-understanding-tutor no longer exposes parameters; users
  choose scope, one of four views, and one of three delivery modes in natural
  language. change-verification reports pre-existing failures as UNRELATED
  without blocking. Deleted /deep, /cif, /jira_log_Create,
  /chezmoi-audit, and the three /supermemory-* commands (zero use).
  Moved copywriting and copy-editing out of the global skill directory
  into the optional content asset profile.
- Important records:
  - Evidence came from ~/.local/share/opencode/opencode.db (message and part
    tables); the most frequent corrections were scope expansion, learning output
    format, unnecessary questions, slow subagent workflows, and unexplained
    jargon.
  - config/external-assets.json in the chezmoi source was already ahead of the
    runtime copy (love-tutor profile, human-skill-tree revision); applying the
    new content profile also deployed those pending source changes.
  - The global core asset profile was re-applied so ~/.agents/skills copies of
    the implementation-understanding skills match the new source.
  - Project-specific facts (no EF migrations, build fast path, conventions,
    Bizform subjectTypeId) were written to E:/Project/GSS_ESG2412/AGENTS.md,
    which is outside chezmoi and excluded from that repository's git index.
- Portability: No absolute paths were added to shared files; /worklog uses
  ~/Documents/jira. .chezmoiremove carries the deleted commands and moved
  skill directories so other machines drop them on apply.
- Chezmoi: Updated managed files, deleted seven command sources, moved two skill
  directories with git mv, applied scoped targets, and removed the runtime
  copies of deleted and moved paths.
- Verification: Scoped chezmoi status is clean for every touched target;
  xternal-assets.json parses; all edited sources are LF-only;
  ~/.agents/skills/implementation-understanding-tutor/SKILL.md hash matches
  the source. Agent behaviour in live sessions is not yet exercised; restart
  OpenCode to load the new definitions.

## 2026-09-18T23:39:13+08:00 - Deploy the pending asset manager script and frontmatter metadata

- Status: Completed
- Machine: tc-tseng
- Platform: Microsoft Windows 10.0.26200 / X64
- Scope: `scripts/opencode-assets.ps1`, `config/assets/skills/human-skill-tree-frontmatter.json`
- Summary: Applied two managed targets that had been committed on 2026-09-12 but
  never written to this machine. The asset manager can now inject managed
  frontmatter into skills-cli assets, and its TUI hides `provenance-only`
  entries that cannot be installed.
- Important records:
  - Earlier today the new `content` profile was applied, which also carried the
    pending `external-assets.json` revision. That file declares a `frontmatter`
    block for `human-skill-tree` pointing at
    `~/.config/opencode/config/assets/skills/human-skill-tree-frontmatter.json`,
    but the deployed script had no `Add-SkillsCliFrontmatter` function and the
    metadata file was absent. Installing or refreshing that asset would have
    produced skills without frontmatter. Applying both targets removes the
    mismatch.
  - The script gains `Add-SkillsCliFrontmatter`, a `Test-Catalog` rule that
    restricts `frontmatter` to the `skills-cli` channel and rejects wildcard
    skill lists, a `selectableAssets` filter that keeps `provenance-only` assets
    out of the TUI counts and pickers, and an overlay array-construction fix.
  - The deployed copy held no local edits; every difference was an older version
    of a line the 2026-09-12 commit replaced, so applying lost nothing.
- Portability: Both files were already managed and machine-neutral. The
  frontmatter source path is expressed with `~` in `external-assets.json`.
- Chezmoi: Applied the two existing managed targets only. No source file was
  modified and no `run_` script was triggered.
- Verification: Scoped `chezmoi status` is clean for both targets, the deployed
  script now resolves `Add-SkillsCliFrontmatter` at line 752, and the metadata
  file exists. The asset manager was not executed, so frontmatter injection is
  unverified at runtime.

## 2026-09-21T15:12:17+08:00 - Upgrade oh-my-opencode-slim to the dual-host 2.2.22 release

- Status: Completed
- Machine: TC-TSENG
- Platform: Microsoft Windows 10.0.26200 / X64
- Scope: `config/external-assets.json`, `scripts/opencode-assets.ps1`,
  `config/skills-registry.md`, `tests/opencode-assets-slim8.fixture.ps1`
- Summary: The `oh-my-opencode-slim` asset now pins `2.2.22` (revision
  `3685293ae6896deca1d85a14a38ba47510a50add`). That release exports
  `{ id, server, setup }`, so OpenCode V1 (`server()`, >=1.18.29) and OpenCode
  V2 (`setup()`, >=2.0.7) load the same npm spec from the same project
  `.opencode/opencode.json`. No V1/V2 split is needed in the Asset Manager.
- Important records:
  - The manager keeps writing the V1-shaped `plugin` array because V2
    normalizes it in memory and V1 would crash on V2-only shapes. A new
    `Set-ManagedPluginSpec` helper refuses to touch a project config that
    already has the V2-native `plugins` key, since V2 would then silently
    ignore the `plugin` array the manager writes.
  - `Set-ManagedPluginSpec` also removes the previous lock entry's
    `pluginSpecs` before adding the new spec. Before this fix, re-running
    `apply` after a version bump left both `@2.2.10` and `@2.2.22` in the
    project config. Both `opencode-plugin` code paths (slim and ponytail) use
    the helper.
  - The 8-skill `Slim8SkillNames` list is unchanged. `2.2.22` ships a ninth
    directory, `src/skills/loop-engineering`, but it is not in the upstream
    `CUSTOM_SKILLS` registry, so the plugin never syncs it and no tombstone is
    required.
  - The plugin resolves its tombstone manifest from `XDG_CONFIG_HOME`, so the
    V2 sandbox needs `~/.opencode-v2/xdg/config/opencode/.oh-my-opencode-slim`
    to reach the same file; that junction is recorded in the `~/.opencode-v2`
    changelog. Without it a V2 session would reinstall the eight skills into
    the shared `skills/` junction and V1 would adopt them back as `managed`.
  - Existing projects still hold `oh-my-opencode-slim@2.2.10` in their
    `.opencode/opencode.json` until `opencode-assets.ps1 apply` is re-run in
    each project. The `orchestrator` overlays were not re-reviewed for the V2
    native-delegation wording (`subagent(...)` instead of `task(...)`).
- Portability: All paths use `~` or are project-relative; no new
  machine-specific literals.
- Chezmoi: Updated four existing managed targets and applied them. The
  content-hash trigger in `run_onchange_after_install-opencode-external-assets`
  re-ran the global `core` profile install as designed.
- Verification: `tests/opencode-assets-slim8.fixture.ps1` passes, including a
  new case that upgrades `2.2.21` to `2.2.22` and asserts a single plugin spec
  in the project config and lock. `opencode-assets.ps1 doctor -Json` reports
  `valid: true` with no drift. Scoped `chezmoi status` is clean and all edited
  sources are LF-only. Loading `2.2.22` in a live V1 or V2 project session was
  not exercised.

## 2026-09-22T00:36:10+08:00 - Point V2 command frontmatter at path-derived agent IDs

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows 11 x64
- Scope: commands/fable-method.md, commands/fable-judge.md,
  commands/fable-loop.md, commands/selfmade/fable.md,
  commands/selfmade/mentor.md, commands/selfmade/socratic.md,
  commands/selfmade/learning-roadmap.md, commands/selfmade/feynman.md
- Summary: Eight V2 commands referenced agents by the bare `name:` value from
  the agent frontmatter. V2 ignores `name:` and derives the agent ID from the
  file path, so every one of them failed with `Agent not found`. Each command
  now names the full V2 agent ID.
- Important records:
  - V1 honors the agent frontmatter `name:` field, so `agent/selfmade/fable-agent.md`
    is `FableAgent` on V1 and `selfmade/fable-agent` on V2. The same split
    applies to `Mentor`, `Facilitator`, `Navigator`, and `Deconstructor`, which
    become `selfmade/subagents/learning/<Name>` on V2.
  - Only `commands/` was edited. V2 reads `commands/` and V1 reads `command/`:
    the V2 server lists exactly the 21 files in `commands/` plus four builtin
    and plugin commands, and none of the `command/`-only names. V1 behavior is
    unchanged.
  - The agent Markdown files were deliberately left alone. Renaming them to
    match the V1 `name:` value would flatten the `selfmade/` hierarchy and risk
    ID collisions.
- Portability: Agent IDs are repository-relative; no machine-specific literals.
- Chezmoi: Updated eight existing managed targets and applied them.
- Verification: Scoped `chezmoi status` for `.config/opencode/commands` is
  clean, all eight sources remain LF-only, and the rendered targets show the
  full agent IDs. The registered V2 agent IDs were read from
  `opencode2 api get /api/agent`. Running the commands interactively was not
  exercised.
## 2026-09-22T01:02:00+08:00 - Make AGENTS.md runtime-neutral and record the V1/V2 boundaries

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows 11 x64
- Scope: AGENTS.md.tmpl, skills/ (slim8 isolation, unmanaged)
- Summary: `AGENTS.md.tmpl` no longer renders a chezmoi source directory, and a
  new `V1 and V2 boundaries` section records the four rules that caused this
  week's failures. The eight `oh-my-opencode-slim` skills were also moved out of
  the shared global `skills/` tree into the two projects that use them.
- Important records:
  - The AGENTS.md drift was not a manual edit. Line 67 rendered
    `{{ .chezmoi.sourceDir }}`, and chezmoi resolves that through the V2
    junction as `~/.opencode-v2/xdg/data/chezmoi` but as `~/.local/share/chezmoi`
    under V1. Whichever runtime applied last won, so the target flip-flopped.
    The template now tells the reader to run `chezmoi source-path` instead, and
    the file renders identically from both runtimes.
  - Recorded boundaries: V1 reads `command/` and V2 reads `commands/`; V2
    derives agent IDs from the file path and ignores frontmatter `name:`; the
    global `skills/` tree is shared and must not receive third-party installs;
    no shared file may contain a runtime-specific absolute path.
  - `opencode-assets.ps1 slim8-migration -MigrationMode apply` backed up and
    removed `simplify`, `codemap`, `clonedeps`, `deepwork`,
    `verification-planning`, `reflect`, `oh-my-opencode-slim`, and `worktrees`
    from `~/.config/opencode/skills`, then wrote `deleted` tombstones. Backup:
    `~/.local/state/opencode/slim8-skills-isolation-backups/20260921T164641265Z-c5163ef6812c435e8720ff710ca08ba6`.
    Restore with `slim8-migration -MigrationMode restore`. None of the eight was
    chezmoi-managed, and the manifest showed `lastManagedHash == lastSeenHash`,
    so nothing hand-written was lost. The migration classified them as
    `customized` only because it compares on-disk 2.2.10 content against the
    pinned 2.2.22 bundle.
  - `officialWebsite` and `sip-pos-ezpay/invoice-service` were re-applied at
    `oh-my-opencode-slim@2.2.22`, which is dual-host, so the plugin now loads on
    both runtimes. Their eight skills are project-local under `.opencode/skills`.
    `@dietrichgebert/ponytail@4.9.0` was dropped from both: it has no V2
    entrypoint and upstream has five unmerged V2 pull requests.
- Portability: The template no longer emits any absolute path. The boundary
  rules name only `~`-relative locations.
- Chezmoi: Updated one existing managed template and applied it. The slim8
  migration and the project assets are outside chezmoi by design.
- Verification: `chezmoi status` for the whole home directory is clean, the
  rendered `AGENTS.md` is LF-only and contains no source directory literal, and
  `opencode-assets.ps1 status` reports every asset and overlay as `installed` in
  both projects. The `sippos-pre` MCP block in `invoice-service` survived the
  apply unchanged. Running the slim orchestrator in a live session was not
  exercised.

## 2026-09-23T11:07:46+08:00 - Move opencode-mem to a pinned shared clone

- Status: Partial
- Machine: TC-TSENG
- Platform: Windows 10.0.26200 amd64
- Scope: `opencode.json.tmpl` (V1 and V2), `run_onchange_after_build-opencode-mem.ps1.tmpl`
- Summary: opencode-mem now loads from one clone at
  `~/.local/share/opencode-plugins/opencode-mem`, pinned to upstream commit
  `cec1de4` (PR #311, native V2 adapter). V1 loads `dist/plugin.js`; V2 loads
  the package directory.
- Important records:
  - The chezmoi-managed copy under `~/.config/opencode/plugins/opencode-mem`
    was forgotten (107 files). The old clone was moved to
    `~/.local/share/opencode-plugins/opencode-mem.bak-20260923`.
  - The build script now clones, checks out the pinned commit, installs root and
    `web/` dependencies, and builds. Change `$commit` to upgrade.
  - Both runtimes share `~/.config/opencode/opencode-mem.jsonc` and
    `~/.opencode-mem` (hardcoded upstream). Do not run V1 and V2 together.
- Portability: Paths use `.chezmoi.homeDir` in a `file:///` URL; the script is
  Windows-only, as before.
- Chezmoi: `chezmoi forget` auto-committed and pushed all pending source changes
  as `dd6fd07`.
- Verification: Build succeeded; `dist/plugin.js` exports `id`, `setup`, and
  `server`. After `opencode2 reload`, `opencode2 plugin list` did not show
  opencode-mem yet; a V2 service restart is required to confirm. V1 loading was
  not exercised.

## 2026-10-01T10:07:29+08:00 - OmniRoute role combos with reasoning variants

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows amd64
- Scope: `modify_opencode.json`
- Summary: Replaced the single `opus-5-5-with-codex-fallback` OmniRoute model
  with six combo models: `claude-opus`, `claude-fable`, `claude-sonnet`,
  `codex-sol`, `codex-astra`, `codex-luna`. Each has `low`/`medium`/
  `high`/`xhigh` variants that send `reasoningEffort`. Root `model`,
  `plan` and `general` use `omniroute/claude-opus`; `explore` uses
  `omniroute/claude-sonnet`.
- Important records:
  - Each OmniRoute combo is `priority` with the main-subscription model first
    (quota-only fallback) and the other subscription's cheaper equivalent second.
  - Switch the main subscription monthly by replacing `claude-*` with `codex-*`.
  - The Implementer subagent model lives in opencode-assets (commit `c334e5d`):
    `omniroute/claude-sonnet` with variant `high`.
- Portability: No machine paths added; requires a local OmniRoute on port 20128.
- Chezmoi: Already managed; source updated and target applied.
- Verification: Rendered `opencode.json` parses and lists the six models;
  scoped `chezmoi diff` is empty. Requests through the combos and variant
  pass-through were not exercised.

## 2026-11-17T11:02:38+08:00 - Stop double paste outside psmux

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `cli.json` (`modify_cli.json` keybinds)
- Summary: Rebound `prompt.paste` from the default `ctrl+v` to `ctrl+alt+v`, so the raw Ctrl+V that noctty sends before its bracketed paste no longer makes OpenCode read the clipboard a second time.
- Important records:
  - Root cause: noctty `ctrl+v=text:\x16` + `chain=paste_from_clipboard`. Outside psmux, OpenCode received both the Ctrl+V key (`prompt.paste` reads clipboard) and the bracketed paste (`onPaste`), so text pasted twice.
  - Image paste outside psmux still works: OpenCode `onPaste` dispatches `prompt.paste` when a bracketed paste is empty (image-only clipboard).
  - Inside psmux, the root `C-v` binding now sends `C-M-v` for image-only clipboards (see psmux changelog).
- Portability: Platform-neutral keybind; no paths.
- Chezmoi: Updated the managed source and applied only `cli.json`.
- Verification: Scoped apply only. Pasting text and an image in OpenCode was not performed by the agent.

## 2026-11-18T09:21:12+08:00 - Restore the default Ctrl+V paste binding

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `cli.json` (`modify_cli.json` keybinds)
- Summary: Removed `prompt.paste = ctrl+alt+v`, so OpenCode binds `prompt.paste` to its default Ctrl+V again.
- Important records:
  - The 2026-11-17 rebind broke image paste inside psmux: psmux passes noctty's raw `\x16` to the pane for an image-only clipboard, and that key was the only thing that made OpenCode read the image.
  - The double text paste outside psmux is fixed in noctty instead, which no longer sends `\x16` (see the noctty changelog).
- Portability: Platform-neutral keybind; no paths.
- Chezmoi: Updated the managed source and applied only `cli.json`.
- Verification: Scoped apply only. Pasting text and an image in OpenCode was not performed by the agent.

## 2026-11-18T15:21:56+08:00 - Reload skills whose text a Magic Context fold removed

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `AGENTS.md` (`AGENTS.md.tmpl`)
- Summary: Added the section "Loaded skills and context folding". Before a reply that continues a skill workflow, the agent checks that the skill's rule text is still in context and loads the skill again when only a summary remains.
- Important records:
  - Evidence: session `ses_e1881ff2affePwqtMKr5JyaFwK` loaded 6 skills at 13:38. A Magic Context `pressure_refold` at 14:38:27 had its baseline end at the last skill-load message. The reply generated in that request walked 6 declarations with 5 code segments, against the skill's limit of 3. The prompt recorded at 14:54:25 contained none of the 6 skill texts.
  - The rule is in `AGENTS.md` because the system prompt is not folded. The same rule inside a skill is removed together with the skill.
  - Not chosen: Magic Context `protected_tools` for the `skill` tool. Its schema text says the raw result leaves at the next fold. This was not tested.
  - The related skill edits (declaration cap, reference placement, one term per concept, shorter checklist) are in the `opencode-assets` repository changelog.
- Portability: Text only; no paths.
- Chezmoi: Updated the managed source and applied only `AGENTS.md` and this changelog.
- Verification: Scoped apply and `chezmoi status` only. No session was run across a fold to confirm that the agent reloads the skill.

## 2026-11-19T17:05:16+08:00 - Declare the real context limits of the OmniRoute models

- Status: Completed
- Machine: TC-TSENG
- Platform: windows/x64
- Scope: `opencode.json` (`modify_opencode.json`)
- Summary: Added `limit: { context: 872000, output: 128000 }` to the six `omniroute` models. Without it OpenCode assumes 200,000 / 32,000 for a model that is not in its catalog.
- Important records:
  - Source of the values: the OmniRoute `/v1/models` endpoint reports `context_length=872000`, `max_input_tokens=872000`, `max_output_tokens=128000` for all six combos.
  - Reason: Magic Context derived a 168k limit from the fallback and folded at about 109k. A Code-Mentor session folded 18 times in 22 minutes. The fold threshold itself is set in the cortexkit changelog of the same date.
- Portability: The values describe the OmniRoute combos, not the machine. A machine whose `omnirouteBaseURL` points to a different OmniRoute instance must report the same limits.
- Chezmoi: Updated the managed source and applied only `opencode.json` and this changelog.
- Verification: Scoped apply and `chezmoi status` only. The rendered file contains six `"context": 872000` entries. No session was run after an OpenCode restart.

## 2026-12-19T15:05:03+08:00 - Delegate more code changes to Implementer

- Status: Completed
- Machine: srv2137060
- Platform: Linux x86_64
- Scope: `AGENTS.md`
- Summary: The default implementation flow now covers every code change, including changes the agent derives while investigating. The primary edits directly only on user request or for a single-file, about-10-line, non-logic change (configuration, documentation, version number, comment); everything else goes to `Implementer` (Sonnet).
- Important records:
  - The old "a few lines that is already fully located" exception let the primary skip `Implementer` for most changes.
- Portability: Platform-neutral text.
- Chezmoi: Updated the existing managed source and applied the target.
- Verification: Not verified; observe delegation behavior in later sessions.

## 2026-12-21T12:30:29+08:00 - Resolve autostash conflicts in AGENTS.md and opencode.json

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: AGENTS.md.tmpl, modify_opencode.json
- Summary: A pull restored a local autostash on top of newer upstream edits and left conflict markers in both files. AGENTS.md keeps the upstream Jev section and adds two lines that existed only in the stash: score only with `jev-review_jev_review`, and the `jev-judge` decision rule. opencode.json keeps both provider models, upstream `grok` and stashed `gemini-neon`.
- Important records:
  - The `stash@{0}` autostash entry was left in place and still needs a separate drop.
- Portability: no machine-specific values added.
- Chezmoi: updated; both targets applied.
- Verification: no conflict markers in source or target; the rendered opencode.json parses; both files use LF only.

## 2026-12-23T09:37:53+08:00 - Forbid bold markers around URLs

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: AGENTS.md.tmpl
- Summary: Agents must not wrap an http or https URL in bold markers. They write it bare or enclose it in `()` or `「」`.
- Important records:
  - The closing bold marker was often parsed as part of the URL.
- Portability: Platform-neutral text.
- Chezmoi: Updated the existing managed source and applied the target.
- Verification: Inspected the rendered rule; agent behavior is not verified.

## 2026-12-23T23:36:03+08:00 - Pyramid reply shape and skill selection rules

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: AGENTS.md.tmpl ("Reply shape and communication skills", formerly "Communication skills")
- Summary: Every substantive reply is built as a pyramid. The reader's situation decides which of `wait-what`, `eli5-explainer`, `asd-ste100`, and `iso-24495-plain-language` to load. Repair wins over a format the user names.
- Important records:
  - The rules stay in AGENTS.md because it is always loaded. No separate skill was created.
  - An earlier draft limited each reply to three new concepts and one decision. That limit was dropped, so its test results do not cover this text.
- Portability: Platform-neutral text.
- Chezmoi: Updated the existing managed source and applied the target.
- Verification: Inspected the rendered rule; agent behavior is not verified.

## 2026-12-29T14:00:51+08:00 - Global communication contract

- Status: Partial
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: AGENTS.md.tmpl
- Summary: Match answers to user intent, separate evidence from assumptions and distinguish conversation style from project deliverables.
- Important records: Keep one native global source. No per-project copy or OCA changes.
- Portability: Platform-neutral English instructions.
- Chezmoi: Updated the existing managed template and applied AGENTS.md.
- Verification: Live instruction updates received; scoped status clean and diff check passed. Iris answered the same selection question before and after; both distinguished current state from history. Cross-project and post-fold behavior not verified.

## 2026-12-29T14:53:09+08:00 - Required pyramid shape in the communication contract

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: AGENTS.md.tmpl (Communication contract, Reply shape and communication skills)
- Summary: Pyramid shape is required and checkable: true first sentence, two to four bold full-sentence claims, evidence under each claim. The two sections shrank from 5823 to 3315 characters.
- Important records:
  - The previous wording made structure optional. Session ses_d4068bb77ffeauCrpicYiqmMb3 received it at 14:02:50 and still answered without a pyramid, so loading was not the cause.
- Portability: Platform-neutral text.
- Chezmoi: Updated the existing managed template and applied AGENTS.md.
- Verification: Two new kratos sessions in the DTM03 worktree used bold claim sentences with evidence below. Both still put a production-site risk after the pyramid. Other primary agents, long sessions, and post-fold behavior are not verified.

## 2026-12-30T01:17:00+08:00 - Load wait-what on confusion and limit reply load

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: AGENTS.md.tmpl (Communication contract, Reply shape and communication skills)
- Summary: A confused user triggers a required `wait-what` load. Each reply is limited to one new concept and one decision. The first sentence states only checked facts, and existing things keep their existing names.
- Important records:
  - In 43 real replies after the previous change, `wait-what` was never loaded, although the user said several times that the reply was not understood.
- Portability: Platform-neutral text.
- Chezmoi: Updated the existing managed template and applied AGENTS.md.
- Verification: Replayed three real confused questions from one kratos session, three runs each. All nine runs loaded `wait-what`. Whether the replies are easier to understand is for the user to judge. The one-concept limit, ordinary questions, other primary agents, and post-fold behavior are not verified.

## 2026-12-30T01:20:00+08:00 - Git sync audit list rule

- Status: Completed
- Machine: TC-TSENG
- Platform: Windows x64
- Scope: AGENTS.md.tmpl (Git sync audit list)
- Summary: Agents ask once before adding an unlisted Git project to the shared audit list, and record declined projects.
- Important records:
  - The rule moved here from the unmanaged ~/AGENTS.md. The list and the audit script live in the opencode-assets repository.
- Portability: Each machine keeps its own paths in the untracked local_git-sync-paths.json.
- Chezmoi: Updated the existing managed template; the target was already applied.
- Verification: The audit script ran once on this machine and confirmed all five repositories. Agent behavior is not verified.
## 2026-12-30T01:36:49+08:00 - Give the user Nushell commands

- Status: Completed
- Machine: DESKTOP-3JHKCAP
- Platform: Windows x64
- Scope: AGENTS.md.tmpl ("Working style")
- Summary: Agents write commands for the user to run in Nushell syntax.
- Important records:
  - The agent's own `shell` tool is unchanged. The `shell` field in `opencode.json` stays unset because it also changes the shell that agents use.
- Portability: Platform-neutral text.
- Chezmoi: Updated the existing managed source and applied the target.
- Verification: Inspected the rendered rule; agent behavior is not verified.
