# 05 — Troubleshooting log

Add rows as problems actually happen. Exact command + exact error text,
then what fixed it (or "unresolved"). Do not add hypothetical problems.

| Date | Who | Step / command | Exact error or symptom | Fix or status |
| --- | --- | --- | --- | --- |
| _example_ | _name_ | `noca gateway status` | _paste exact output_ | _what worked, or unresolved_ |
| 2026-12-22 | Ky | `noca task session start docs-native --session-id lite-001` | `Error: task Lite command requires a Lite sandbox; recreate docs-native with noca sandbox create --lite` | Native sandboxes cannot run Lite sessions. Keep `docs-native` for Native mode and create a separate Lite sandbox (`noca sandbox create --lite --name docs-lite ...`). |
| 2026-12-22 | Ky | `noca sandbox create --name docs-lite --lite ...` | `No available VMs for linking` (came up Ready but unlinked) | One sandbox per VM. Unlink `docs-native` first (`noca sandbox unlink docs-native`), then `noca sandbox link docs-lite vm-1797982751697313000`. |
| 2026-12-22 | agent | `noca sandbox unlink docs-native` | `Error: prepare policy lock for sandbox "docs-native": create lock directory: mkdir /Users/kyree/.noca: file exists` | Cause unresolved (sandboxed agent run); unlink had already taken effect in the user's terminal. |
| 2026-12-22 | agent | `noca task send docs-lite --service terminal --method GET --path /command/working-directory` | `Error: read sandbox registry: open /Users/kyree/.noca/sandboxes.yaml: operation not permitted` | Blocked in sandboxed agent shell; run in user's terminal (pending). |
| 2026-12-22 | note | untracked repo files `host-local`, `probe` | 0-byte empty files created `Dec 22 19:15` | Untracked; do not commit. |

## Known checks from the quickstart

- `docker info` must show a Server section with `Name: colima` and
  `OSType: linux` on macOS, with `DOCKER_HOST` pointing at Colima's socket
  in the same terminal.
- `multipass list` returning `No instances found.` is fine — it means the
  service is reachable.
- `noca version` must match the pinned tag (`v0.0.1` → `noca 0.0.1`).
- Gateway status must show `connected` before creating sandboxes.
- `noca vm test` and `noca vm services status` must pass before linking.
- `noca router probe` checks connectivity only; it does not validate your
  model provider or key. The first Native task does that.
