# 05 — Troubleshooting log

Add rows as problems actually happen. Exact command + exact error text,
then what fixed it (or "unresolved"). Do not add hypothetical problems.

| Date | Who | Step / command | Exact error or symptom | Fix or status |
| --- | --- | --- | --- | --- |
| _example_ | _name_ | `noca gateway status` | _paste exact output_ | _what worked, or unresolved_ |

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
