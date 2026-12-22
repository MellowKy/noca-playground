# 06 — Sharing this project with people

Goal: someone new can open this folder (or repo), understand what we are
doing, run the preflight, and help — without needing a call first.

## Option A: share the folder/zip (fastest)

Send the `noca-playground` folder or its zip. Tell people to start with
`README.md`, then run `bash scripts/preflight-macos.sh` and send back the
output. Good for a first look; weak for tracking changes.

## Option B: GitHub repo (recommended once people start helping)

1. Create a new repository (suggested name: `noca-playground`). Ky chose **public** on 2026-12-22 so people can find it and help
   without an invite. Public means the no-secrets / no-real-data checklist
   below is mandatory before every push.
2. Push this folder as the initial commit. The `.gitignore` already blocks
   common secret files, but still eyeball the file list before pushing.
3. Invite collaborators. Point them at `README.md` and `CONTRIBUTING.md`.
4. Turn on issues and add labels: `setup`, `lite-mode`, `native-mode`,
   `question`, `safety`, `docs`.
5. One branch + small PR per experiment or doc fix.

## Before sharing anywhere, check

- [ ] No API keys, tokens, passwords, or credential files in the folder
- [ ] No screenshots with personal/work information
- [ ] No real data files — synthetic/public only
- [ ] Status labels are honest (planned vs actually run)
- [ ] Safety rules doc is present and linked from the README

## Message you can copy/paste to invite someone

> I'm playing with NVIDIA NOCA, an experimental open-source computer-use
> agent toolkit (agent in a sandbox, disposable VM as the target). I set up
> a small shared lab folder with setup docs, safety rules, and experiment
> logs so we can learn it together. Start with the README, run the
> read-only preflight script, and send me the output. First goal is Lite
> mode — no API key needed. Rules: disposable VM only, no real data, no
> keys in the repo.
