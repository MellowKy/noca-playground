# 02 — Lite mode playbook (start here)

Lite mode is the learning mode: NOCA has no model loop, and **direct Lite
requests do not require a NOCA model route** — no API key, no model bill.
You (or a local coding agent) read each observation and choose each
controller request yourself, via `task session`, `task view`, and
`task send`.

Status: **in progress (2026-12-22).** `docs-lite` is created, linked to
`vm-1797982751697313000`, session `lite-001` has completed `seq 1`–`11`
(including screenshot, accessibility roots, terminal working directory and
execute, browser session/state/navigation, and stale `state_id` rejection
`410 state_expired`). Cleanup is **pending**.

## Before you start

- Setup complete per [01-setup-macos.md](01-setup-macos.md): gateway
  connected, disposable VM created, router probe passed.
- **Separate Lite sandbox required (one sandbox per VM):** A Native
  sandbox (like `docs-native`) cannot run Lite sessions. Create a
  dedicated Lite sandbox with `--lite`. Because only one sandbox can be
  linked to a VM at a time, unlink `docs-native` (keeping it ready for
  later Native play) before linking `docs-lite`:
  ```bash
  noca sandbox create --name docs-lite --lite --base-tag "$NOCA_TAG" --pull-policy always
  noca sandbox unlink docs-native
  noca sandbox link docs-lite "$TARGET_VM"
  ```
  _(Verified 2026-12-22: `docs-lite` came up Ready but unlinked until `docs-native` was unlinked.)_
- Safety rules read: [04-safety-rules.md](04-safety-rules.md).
- Exact Lite CLI syntax (verified against `noca` v0.0.1 `--help`):
  - Session lifecycle (`start` verified 2026-12-22; `status` / `terminate` **pending**):
    - `noca task session start <target> --session-id <id>`
    - `noca task session status <target> --session-id <id>`
    - `noca task session terminate <target> --session-id <id>`
  - Desktop screenshot (`state_id` for `computer` `/actions`; verified 2026-12-22):
    ```
    noca task view <target> [flags]
    ```
  - Direct service request (`computer`, `browser`, or `terminal`; paths
    must be routes listed by `noca sandbox tools`; `GET computer /accessibility/roots` verified 2026-12-22):
    ```
    noca task send <target> --service <computer|browser|terminal> --method <GET|POST|DELETE> --path <service-path> [--json '<body>'] [--param key=value]... [--timeout <seconds>] [flags]
    ```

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
