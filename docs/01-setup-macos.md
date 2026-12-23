# 01 — Setup on macOS (Apple silicon)

Source: NOCA quickstart, read 2026-12-22. If a command here disagrees with
the current quickstart, the quickstart wins — then fix this file.
Status: **verified on macOS (2026-12-22)** for NOCA `v0.0.1` (OpenShell
`v0.1.4` gateway ready at `https://127.0.0.1:8080`, disposable VM
`vm-1797982751697313000` at `192.168.252.3` with controllers on
8000/8001/8002 ready, `docs-native` probed then unlinked, and `docs-lite`
created with `--lite` and linked to the VM). Note: Step 6 creates a
Native sandbox (`docs-native`); Lite mode requires a separate sandbox
created with `--lite`, and only one sandbox can be linked per VM (see
[02-lite-mode-playbook.md](02-lite-mode-playbook.md)).

Keep the same Bash terminal open throughout setup.

## Step 0 — Preflight (read-only, installs nothing)

```bash
bash scripts/preflight-macos.sh
```

Share the output with the group before installing anything, so we install
only what is missing.

## Step 1 — Install missing tools

Only install what preflight showed as missing:

```bash
brew install docker colima cosign
brew install --cask multipass
```

An "already installed" message is fine.

## Step 2 — Start the Linux Docker engine (Colima)

```bash
colima start
export DOCKER_HOST="unix://$HOME/.colima/default/docker.sock"
```

Checks that must pass before continuing:

| Command | Expected |
| --- | --- |
| `docker info` | A Server section with `Name: colima` and `OSType: linux` |
| `multipass list` | A VM list, or `No instances found.` |
| `cosign version` | Version info including a `GitVersion:` line |

## Step 3 — Install the NOCA CLI (pinned release)

```bash
NOCA_TAG=v0.0.1
curl -fsSL "https://github.com/NVIDIA/NOCA/releases/download/$NOCA_TAG/install.sh" | NOCA_INSTALL_VERSION="$NOCA_TAG" sh
export PATH="$HOME/.local/bin:$PATH"
noca version
```

`noca version` should print `noca 0.0.1` plus commit/build date. Record the
exact output in your experiment log.

> Before running any `curl | sh` installer, it is reasonable to download the
> script and read it first. That is a good first contribution: note what it
> does in `notes/questions.md` or the experiment log.

## Step 4 — Start the gateway

```bash
noca gateway start
noca gateway status
```

NOCA downloads OpenShell automatically on first use. Continue when status
shows `connected`. (On macOS, skip the Linux/WSL2 credential-backend step in
the quickstart.)

## Step 5 — Create the disposable desktop target

```bash
multipass list
noca vm create --service-tag "$NOCA_TAG"
noca vm list
```

This provisions an Ubuntu 24.04 desktop and installs the target controllers.
Open the printed **View desktop** URL and keep that session available. Copy
the exact target name from `vm list`, then:

```bash
read -r -p 'Target name from vm list: ' TARGET_VM
noca vm test "$TARGET_VM"
noca vm services status "$TARGET_VM"
```

Both checks must pass: SSH connectivity OK, and computer/browser/terminal
services ready.

## Step 6 — Create and link the sandbox

```bash
noca sandbox create --name docs-native --base-tag "$NOCA_TAG" --pull-policy always
noca sandbox link docs-native "$TARGET_VM"
noca sandbox info docs-native
noca router probe docs-native
```

If sandbox creation offers to link a target interactively, decline and use
the explicit link command. The router probe checks sandbox-to-router
connectivity; it does not call a model provider.

## Where to go next

- Play with no model/key: [02-lite-mode-playbook.md](02-lite-mode-playbook.md)
- Let a model drive: [03-native-mode.md](03-native-mode.md) — read the cost
  and approval notes first.
