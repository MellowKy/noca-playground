# 02 — Lite mode playbook (start here)

Lite mode is the learning mode: NOCA has no model loop, and **direct Lite
requests do not require a NOCA model route** — no API key, no model bill.
You (or a local coding agent) read each observation and choose each
controller request yourself, via `task session`, `task view`, and
`task send`.

Status: **planned, not yet run.** The first person to run this should
replace guesses with exact commands and outputs, and log it as
`experiments/001-first-look-lite.md`.

## Before you start

- Setup complete per [01-setup-macos.md](01-setup-macos.md): gateway
  connected, disposable VM created, sandbox linked, router probe passed.
- Safety rules read: [04-safety-rules.md](04-safety-rules.md).
- Check exact Lite syntax on your installed version first
  (`noca task --help` and the CLI reference in `docs/resources.md`).
  Do not copy command syntax from blog posts without checking `--help`.

## First-look session goals

Keep the first session read-only and boring on purpose:

1. Take a screenshot observation of the VM desktop. What does the payload
   contain? Where is the image/artifact stored?
2. Read the accessibility tree / observation roots. How are elements
   identified? What does a "state epoch" look like in the response?
3. Ask the browser controller for the current page/DOM state without
   navigating anywhere sensitive.
4. Run a harmless terminal command in the VM (e.g. `whoami`, `pwd`,
   `ls`) through the terminal controller. Note how output and exit code
   come back.
5. Try a deliberately stale action (act on an old observation) and record
   how the controller rejects it. This is the state-bound safety behavior
   worth understanding.

## What to capture for the group

- Exact commands and trimmed outputs (redact any credential material).
- One screenshot of the VM desktop as the agent sees it.
- Anything surprising: latency, payload size, confusing fields, errors.
- Questions added to `notes/questions.md`.

## Cleanup

Note how to stop the session/sandbox and how to delete the VM when done.
Record the exact commands you used; do not leave VMs running by accident.
