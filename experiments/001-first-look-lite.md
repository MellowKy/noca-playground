# 001 — First look: Lite mode, read-only

- **Status:** in progress (`lite-001` verified through `seq 11`, including stale `state_id` rejection `410 state_expired`; cleanup pending)
- **Owner:** Ky
- **Date:** 2026-12-22
- **Goal (one sentence):** Install NOCA on an Apple silicon Mac, link a
  disposable Ubuntu VM, and drive it manually in Lite mode to see the
  controller payloads.
- **Mode:** Lite (no model route, no API key)
- **NOCA release tag:** v0.0.1 (verified)
- **Operator machine/OS:** Apple silicon Mac (arm64), macOS 26.6.2 (build 25G83), 16 GB RAM, 193 GiB free disk
- **Target:** disposable Multipass Ubuntu 24.04 VM `vm-1797982751697313000` (`192.168.252.3`)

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

noca router probe docs-native
# pong, $0, no API key

noca task session start docs-native --session-id lite-001
# Error: task Lite command requires a Lite sandbox; recreate docs-native with `noca sandbox create --lite`

noca sandbox create --name docs-lite --lite --base-tag v0.0.1 --pull-policy always
# Ready, unlinked ("No available VMs for linking")

noca sandbox unlink docs-native
noca sandbox link docs-lite vm-1797982751697313000

noca task session start docs-lite --session-id lite-001
# status running, artifacts_dir /app/.noca_runs/lite/lite-001

noca task view docs-lite
# seq 1, 1920x1080 PNG, /app/.noca_runs/lite/lite-001/screenshots/1.png

noca sandbox tools docs-lite
# computer (screenshot/accessibility/mouse/keyboard), browser (navigation/interaction/state), terminal (command/file/operation)

noca task send docs-lite --service computer --method GET --path /accessibility/roots
# 200, seq 2, mutating false, 13,799-byte body, not truncated
```

_Attempted in agent shell and blocked:_
```bash
~/.local/bin/noca task send docs-lite --service terminal --method GET --path /command/working-directory
# Error: read sandbox registry: open /Users/kyree/.noca/sandboxes.yaml: operation not permitted
```

_Still **pending**:_
- Cleanup sequence (`noca task session terminate`, sandbox/VM decision)

_Verified via `noca task session status docs-lite` (`request_count: 11`, `error_count: 1`, `status: running`):_

| Seq | Service | Method & Path | Status | Duration (ms) |
| --- | --- | --- | --- | --- |
| 1 | computer | `GET /screenshot/` | 200 | 491 |
| 2 | computer | `GET /accessibility/roots` | 200 | 137 |
| 3 | terminal | `GET /command/working-directory` | 200 | 92 |
| 4 | terminal | `GET /command/working-directory` | 200 | 74 |
| 5 | browser | `GET /session/list` | 200 | 77 |
| 6 | terminal | `POST /command/execute` | 200 | 102 |
| 7 | browser | `POST /session/initiate` | 200 | 81 |
| 8 | browser | `POST /state/get_current_state` | 200 | 756 |
| 9 | browser | `POST /navigation/go_to_url` | 200 | 403 |
| 10 | browser | `POST /state/get_current_state` | 200 | 298 |
| 11 | computer | `POST /mouse/click` (stale `state_id`) | 410 | 89 |

_Stale `state_id` rejection test (`seq 11`):_
```bash
noca task send docs-lite --service computer --method POST --path /mouse/click --json '{"state_id":"state_gFwtkxDnDWlR0gAAAAAAAAA4BwVrQEdjHF5j3JjlZZcpPx_b","target":{"point":{"space":"capture_px","x":1500,"y":500}}}'
# HTTP 410, error.code: "state_expired", error.message: "The requested state has expired.", retryable: false, mutating: true
```

## What actually happened

### Preflight (2026-12-22, read-only)

- Present: `brew` (`/opt/homebrew/bin/brew`), `docker` CLI 29.10.1
  (`/usr/local/bin/docker`)
- Missing: `colima`, `multipass`, `cosign`, `noca`
- Docker engine check failed: daemon not running
  (`failed to connect to the docker API at
  unix:///Users/kyree/.docker/run/docker.sock`). Expected at this stage —
  the quickstart path uses Colima as the Linux Docker engine, which was
  not installed yet.

### Setup and Lite session (2026-12-22)

- **Gateway:** NOCA `v0.0.1`, gateway ready at `https://127.0.0.1:8080` (OpenShell `v0.1.4`).
- **Disposable VM:** `vm-1797982751697313000` at `192.168.252.3`, Xfce desktop seen via noVNC; computer/browser/terminal controllers on `8000`/`8001`/`8002` all ready.
- **Sandbox swap (one sandbox per VM):** `docs-native` probed (`pong`, `$0`, no API key), then unlinked (kept ready for later Native play). `docs-lite` created with `--lite`, linked to `vm-1797982751697313000`.
- **Lite session attempt on Native:** `noca task session start docs-native --session-id lite-001` failed with:
  `Error: task Lite command requires a Lite sandbox; recreate docs-native with `noca sandbox create --lite``
- **Lite session on `docs-lite`:** `lite-001` started (`status running`, `artifacts_dir /app/.noca_runs/lite/lite-001` inside sandbox).
- **First observation (`noca task view docs-lite`):** `seq 1`, `1920x1080` PNG saved in sandbox at `/app/.noca_runs/lite/lite-001/screenshots/1.png`, inline image ~678K chars base64 (~508 KB decoded), plus a `state_id` for later `computer /actions` requests. Desktop: Xfce, Chromium `about:blank`.
- **First send (`GET computer /accessibility/roots`):** `200`, `seq 2`, `mutating false`, 13,799-byte body, not truncated. Two providers: `linux-x11` (visual) and `linux_atspi` (semantic). Roots include display/desktop `1920x1080`, focused Chromium window `"about:blank - Chromium"` `945x1033` at `(10,56)`, and Xfce panel/desktop/window-manager components.

## Evidence

- Preflight output recorded above (2026-12-22).
- Verified CLI outputs from 2026-12-22 (no credentials, tokens, or create-JSON recorded).

## What we learned

- Clone + preflight worked as documented. Initial install list was exactly: `colima`, `cosign`, `multipass` (`docker` CLI and `brew` already present).
- A Native sandbox (`docs-native`) cannot run Lite sessions. Lite requires a separate sandbox created with `--lite`.
- Only one sandbox can be linked to a VM at a time; unlink `docs-native` before linking `docs-lite`.
- `noca task view` returns the full screenshot inline as ~678K chars of base64 (~508 KB decoded) plus a `state_id`.
- `GET computer /accessibility/roots` returns both `linux-x11` (visual) and `linux_atspi` (semantic) trees.

## Next question

- What does a Lite observation payload actually contain, and how big is it?
