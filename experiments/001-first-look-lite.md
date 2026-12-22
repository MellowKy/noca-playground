# 001 — First look: Lite mode, read-only

- **Status:** running
- **Owner:** Ky
- **Date:** started 2026-12-22
- **Goal (one sentence):** Install NOCA on an Apple silicon Mac, link a
  disposable Ubuntu VM, and drive it manually in Lite mode to see the
  controller payloads.
- **Mode:** Lite (no model route, no API key)
- **NOCA release tag:** v0.0.1 (planned pin)
- **Operator machine/OS:** Apple silicon Mac (arm64), macOS 26.6.2 (build 25G83), 16 GB RAM, 193 GiB free disk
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

```bash
git clone https://github.com/MellowKy/noca-playground.git
cd noca-playground
bash scripts/preflight-macos.sh
```

## What actually happened

Preflight ran clean on 2026-12-22 (read-only, nothing installed):

- Present: `brew` (`/opt/homebrew/bin/brew`), `docker` CLI 29.10.1
  (`/usr/local/bin/docker`)
- Missing: `colima`, `multipass`, `cosign`, `noca`
- Docker engine check failed: daemon not running
  (`failed to connect to the docker API at
  unix:///Users/kyree/.docker/run/docker.sock`). Expected at this stage —
  the quickstart path uses Colima as the Linux Docker engine, which is
  not installed yet.

Next: install only the missing tools (`colima`, `cosign`, `multipass`),
start Colima, and re-run the engine checks.

## Evidence

- Preflight output recorded above (2026-12-22). No screenshots yet.

## What we learned

Clone + preflight work as documented. Install list is exactly:
colima, cosign, multipass (docker CLI and brew already present).

## Next question

- What does a Lite observation payload actually contain, and how big is it?
