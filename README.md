# Codex Toys

Lightweight scripts for small, practical tasks while using Codex.

This repository also doubles as the source for the `codex-lightweight-scripts` skill.

## Structure

- `SKILL.md`: skill instructions used by Codex after the skill triggers
- `agents/openai.yaml`: UI metadata for the skill
- `scripts/`: grouped by capability name, then by shell/runtime
- `scripts/<task>/powershell/run.ps1`: PowerShell entrypoint for a task
- `scripts/<task>/bash/run.sh`: Bash entrypoint for a task

## Included Scripts

### `get-rate-limit-reset-credits`

Checks the ChatGPT/Codex rate limit reset credits for the currently signed-in Codex account.

PowerShell:

```powershell
.\scripts\get-rate-limit-reset-credits\powershell\run.ps1
```

Bash:

```bash
bash ./scripts/get-rate-limit-reset-credits/bash/run.sh
```

## Skill Usage

After installing or syncing this folder as a Codex skill, invoke it with:

```text
Use $codex-lightweight-scripts to check my reset credits
```

## Design Goals

- no extra package dependencies
- direct execution in common Codex environments
- small, inspectable scripts
- easy to copy, adapt, or expand

## Notes

- The scripts read authentication data from `~/.codex/auth.json`.
- The Bash version uses simple text extraction to stay dependency-free.
- The PowerShell version is the best fit for this current workspace environment.
