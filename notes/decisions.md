# Decision log

Newest first. One decision per entry: date, decision, why.

## 2026-12-22 — Public repo

Ky changed the repo from private to public so people can find it and help
without needing an invite first. Safety rules still apply: no secrets, no
real data, disposable VM only — public means anything committed is visible
to everyone, so the pre-share checklist in docs/06-sharing-guide.md matters
more, not less.

## 2026-12-22 — Play/learning project, shared lab structure

NOCA exploration is curiosity-driven, not a product or client project.
We keep a shared folder with docs, experiment logs, and safety rules so
other people can help and reproduce what we do.

## 2026-12-22 — Lite mode first

Start in Lite mode: no model route, no API key, no model bill, and we see
the exact controller payloads. Native mode comes after Lite makes sense,
with a spend cap decided first.

## 2026-12-22 — Disposable VM is the only target

Controllers inherit the target account's full permissions, so the target is
always a throwaway VM. No personal/work machines, no real data, approvals
stay on, versions pinned and recorded.
