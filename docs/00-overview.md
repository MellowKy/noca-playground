# 00 — What NOCA is (and is not)

Verified against the NVIDIA/NOCA repo README and the NOCA docs on
2026-12-22. Re-check before relying on this; the project is moving fast.

## What it is

NOCA (NVIDIA-Labs Open Computer Agent) is an experimental, Apache-2.0
research toolkit for secure computer use by AI agents across desktop
applications, browsers, and terminals. The quickstart pins release `v0.0.1`.
It is a research framework, not a turnkey consumer product — expect
VM/Docker/CA wiring and rough edges.

The core idea: separate **where the agent thinks/executes** from **the
machine it modifies**.

## Core parts

| Layer | Where it runs | What it owns |
| --- | --- | --- |
| CLI & TUI (Go) | Operator host | Registers VMs/targets, creates sandboxes, links them, tracks tasks, surfaces approval prompts/logs |
| OpenShell Gateway | Operator host (Docker-backed) | Sandbox identity, execution transport, filesystem/network policy |
| Inference Router (`:8090`) | Operator host | Holds upstream API credentials, resolves aliases (`noca/planning`, `noca/general`, `noca/parser`), forwards model traffic so sandboxes never see raw keys |
| Agent Sandbox (Python / Pydantic AI or Codex) | Isolated OpenShell container (`ghcr.io/nvidia/noca`) | Autonomous loops (or Lite manual-step mode), tool-call validation, approval requests, task state |
| Target Controllers (HTTPS) | Target VM | Computer (`:8000`) accessibility/screenshots/input, Browser (`:8001`) CDP/DOM actions, Terminal (`:8002`) serialized shell commands and file reads/writes |
| Native Host Relay | Operator host | Proxies host MCP calls and scoped SSH/SFTP artifact transfers with host-owned credentials |

## How a run flows

1. **Provision & link:** spin up a target (e.g. a Multipass VM or SSH host)
   and an OpenShell sandbox, then bind them with CA trust and bearer auth.
2. **Probe & route:** `noca router probe` checks sandbox-to-router
   connectivity (`host.openshell.internal:8090/v1`); model calls go through
   the router, controller calls go direct over HTTPS.
3. **Observe → approve → act:** the agent reads accessibility
   roots/screenshots, DOM indices, or shell state, pauses for tool approval
   when configured, and dispatches a state-bound action.
4. **Assess & recover:** planner/executor/assessor roles check outcomes;
   state epochs and locks prevent stale coordinates from blindly replaying.
   Controller restarts do not roll back OS/file changes on the target.

## Modes

- **Native (autonomous):** NOCA's own agent plans and executes through the
  configured model routes, with approval gating and completion assessment.
- **Codex:** OpenAI Codex runs through the sandbox task runner.
- **Lite:** no autonomous model loop and no NOCA model route required. A
  person, script, or local coding agent reads observations and chooses each
  controller request (`task session`, `task view`, `task send`). Best for
  learning the payloads and debugging.

## Security payoff and honest limits

- Payoff: credential isolation at the router, sandboxed runtime policy,
  auditable traces, approvals outside the model's discretion.
- Limit: the sandbox protects the *agent* from leaking keys; it does not
  protect the *target* from whatever an authorized (or prompt-injected)
  agent clicks or runs there. Controllers act through the target user's
  session, so the agent inherits that account's full permissions on the
  target. That is why our target is always a disposable VM.
- No model weights are bundled. Native/Codex modes need an OpenAI-compatible
  endpoint; the general model must accept screenshots and forced tool calls.
  Model calls may cost money.
