# 001 — First look: Lite mode, read-only

- **Status:** planned
- **Owner:** Ky
- **Date:** not run yet
- **Goal (one sentence):** Install NOCA on an Apple silicon Mac, link a
  disposable Ubuntu VM, and drive it manually in Lite mode to see the
  controller payloads.
- **Mode:** Lite (no model route, no API key)
- **NOCA release tag:** v0.0.1 (planned pin)
- **Operator machine/OS:** Apple silicon Mac (record exact model/macOS)
- **Target:** disposable Multipass Ubuntu 24.04 VM created by NOCA

## Plan

1. Run `bash scripts/preflight-macos.sh`; record output here.
2. Install only missing tools (Docker, Colima, Cosign, Multipass).
3. Install CLI `v0.0.1`; record `noca version` output.
4. Start gateway; confirm `connected`.
5. Create VM target; confirm `noca vm test` and services status pass.
6. Create + link sandbox; confirm `noca router probe` passes.
7. Lite session, read-only: screenshot observation, accessibility tree,
   browser state, harmless terminal command (`whoami`).
8. Deliberately stale action; record how it is rejected.
9. Clean up: stop sandbox/VM or record why left running.

## Exact commands run

_Not run yet. Paste exact commands here during the session._

## What actually happened

_Not run yet._

## Evidence

- None captured yet.

## What we learned

_Nothing yet — this is a plan, not a result._

## Next question

- What does a Lite observation payload actually contain, and how big is it?
