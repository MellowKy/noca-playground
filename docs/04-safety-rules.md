# 04 — Safety rules

Short on purpose. These apply to every experiment, no exceptions for
"just playing."

1. **Disposable target only.** The target is always a throwaway VM created
   for this project. Never a personal laptop session, work machine, or any
   machine with real accounts/data on it. The agent inherits the target
   account's full permissions.
2. **No real data.** No personal, client, employer, or student data in the
   VM, in prompts, or in screenshots. Synthetic or public data only.
3. **Secrets stay on the host.** API keys live in the router/host config
   only — never in the sandbox, VM, repo, chat, or screenshots. If a
   secret leaks into any of those, rotate it first, then clean up.
4. **Approvals on.** Tool approvals stay enabled in Native/Codex mode. Read
   what you are approving; "approve all" defeats the thing we are studying.
5. **Read-only first.** First run in any new mode observes only. Writes,
   installs, and outbound network actions come later, one at a time, and
   get logged.
6. **Pin versions.** Record the exact NOCA release tag, CLI version output,
   and model IDs in every experiment log. `latest` is not a version.
7. **Clean up.** Stop sandboxes/VMs when done, or record why they are left
   running and who owns them.
8. **Honest logs.** Record failures and exact errors. Never present a plan,
   a benchmark from NVIDIA's README, or someone else's run as our result.
