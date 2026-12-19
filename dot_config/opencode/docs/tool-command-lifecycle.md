# Tool and Command Lifecycle

Read this file before an unfamiliar command, or one that may be interactive or persistent. The Command And Process Lifecycle Gate in `~/.config/opencode/AGENTS.md` holds the rules for every command: classification, foreground limits, timeouts, background launch, cleanup, and result status. This file does not repeat the gate. It adds the checks for uncertain commands and the tool-specific rules.

## Unfamiliar commands

1. Confirm lifecycle behavior from existing project scripts, tool help, official documentation, or source. Do not start a possibly persistent command merely to discover whether it exits.
2. Prefer a finite, non-interactive mode. Supply explicit flags, input, target scope, and output options when supported.
3. Avoid commands that wait for stdin. Use a non-interactive flag or provide complete input explicitly.
4. Disable optional watch, debug, prompt, pager, and color modes when they can affect completion or machine-readable output.
5. If lifecycle behavior remains uncertain, run the smallest harmless probe in isolation with a short timeout, and state the uncertainty.

## Tests and Validation

- Use one-shot test commands. Disable watch mode explicitly when a runner supports it, for example `--watch=false`, `--run`, or the runner's equivalent.
- Do not enable interactive debugging such as `--pdb`, `--inspect-brk`, breakpoint waiting, or rerun-on-keypress modes.
- Bound test scope and duration when practical. Prefer the closest relevant test before a larger suite.
- When testing code that reads stdin or runs a loop, provide controlled input and enforce a test-level timeout in addition to the command timeout.
- A test process must exit with a meaningful status. Captured output without process completion is not a completed validation.

## PowerShell

- Prefer `pwsh -NoLogo -NoProfile -NonInteractive -Command <command>` for isolated automation.
- Do not use `Read-Host`, `Pause`, `Out-GridView`, `Enter-PSSession`, an interactive `pwsh` process, or commands that open an editor or credential UI.
- Avoid foreground `Wait-Job`, `Receive-Job -Wait`, `Wait-Process`, and unbounded polling unless completion is guaranteed and bounded.
- Use `-Confirm:$false` only when the requested operation is already approved and is not destructive or irreversible. It does not replace required user confirmation.

## Python

- Use finite entry points such as `python -c`, `python -m pytest`, or a specific script that has a defined exit condition.
- Do not run `python` without a script or module because it opens the REPL.
- Do not run persistent modules such as `python -m http.server`, application development servers, notebook servers, or file watchers in the foreground.
- Avoid `input()`, `breakpoint()`, `pdb`, `pytest --pdb`, and debugger wait modes in automation.
- Use unbuffered output (`python -u` or `PYTHONUNBUFFERED=1`) when timely logs are needed to observe readiness or diagnose a timeout.

## Nushell

- Prefer `nu -n -c '<command>'` for isolated, non-interactive execution. Use `--no-config-file` where supported by the installed version when startup configuration must be excluded.
- Do not run `nu` without `-c` or a script because it opens an interactive shell.
- Avoid `input`, interactive selectors, unbounded `loop` blocks, log followers, and watch commands unless input or termination is explicitly controlled.
- Bound streams before collecting them. Do not collect an infinite or externally open-ended stream.

## chezmoi

- Commands such as `chezmoi status`, `chezmoi diff`, `chezmoi managed`, and `chezmoi source-path` are normally finite.
- Treat `chezmoi edit`, `chezmoi cd`, merge tools, password-manager integrations, and commands that invoke an editor, shell, pager, or credential prompt as interactive unless configured otherwise.
- Before `chezmoi apply`, inspect the affected scope for `run_` scripts and external integrations. A script, package manager, password manager, or installer can prompt or remain active even when chezmoi itself is non-interactive.
- Prefer a scoped `chezmoi diff` and, when suitable, `chezmoi apply --dry-run --verbose` before applying. A dry run does not prove that apply-time scripts will terminate.
- Apply only the intended managed targets. Report prompts, timeouts, and script failures instead of bypassing them.

## If a Command Does Not Exit

1. Let the configured timeout stop the tool call if direct interruption is unavailable.
2. Apply the gate's cleanup rule to any child process that remains.
3. Capture available output and report where execution stopped.
4. Choose a finite alternative or the gate's background launch before retrying.
