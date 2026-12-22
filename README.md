# NOCA Playground

A shared exploration lab for **NVIDIA NOCA** (NVIDIA-Labs Open Computer Agent) —
an experimental, Apache-2.0 computer-use toolkit that separates where an AI
agent thinks/executes from the machine whose screen, browser, and shell it
modifies.

**Purpose:** learn how it works by playing with it, together. This is a
curiosity/learning project, not a product and not a client project.

**Status (2026-12-22):** setup documented, nothing installed yet. First
experiment is planned, not run. Anything in this repo that has not actually
been run is labeled *planned* — we do not present plans as results.

## Start here

1. Read [docs/00-overview.md](docs/00-overview.md) — what NOCA is and is not.
2. Read [docs/04-safety-rules.md](docs/04-safety-rules.md) — the short list of
   rules that keep play safe. Non-negotiable.
3. Run the read-only preflight on your Mac:
   `bash scripts/preflight-macos.sh` and share the output.
4. Follow [docs/01-setup-macos.md](docs/01-setup-macos.md) to install and link
   a disposable target VM.
5. Play in Lite mode first: [docs/02-lite-mode-playbook.md](docs/02-lite-mode-playbook.md).
   Lite needs no model route and no API key.
6. Log what you did in `experiments/` using
   [experiments/TEMPLATE.md](experiments/TEMPLATE.md), even if it failed.
   Failures with exact error text are the most useful contributions.

## How to help

See [CONTRIBUTING.md](CONTRIBUTING.md). Short version: claim a question in
[notes/questions.md](notes/questions.md), run an experiment, write up what
actually happened, and attach screenshots/traces to `artifacts/` (redacted).

## Folder map

| Folder | What goes there |
| --- | --- |
| `docs/` | Overview, setup, playbooks, safety, troubleshooting, sharing |
| `experiments/` | One file per experiment: goal, steps, result, evidence |
| `notes/` | Open questions, decision log |
| `scripts/` | Small helper scripts (preflight is read-only) |
| `artifacts/` | Screenshots, traces, logs from runs (redacted, no secrets) |
| `archive/` | Superseded drafts, kept for history |

## Ground rules in one breath

Disposable VM as the only target. No real personal/client/work data. No API
keys in this repo, in the sandbox, or in screenshots. Approvals stay on.
Pin the NOCA release tag we tested and record it in every experiment log.
