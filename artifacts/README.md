# Artifacts

Screenshots, traces, and logs from experiment runs go here.

Rules:

- Redact anything private before adding: names, emails, file paths with
  personal info, notifications, browser tabs.
- Never add credential material. If a log contains a token/key, do not
  commit it — rotate the secret and note the incident in the experiment log.
- Name files after the experiment: `001-desktop-observation.png`,
  `001-task-events.txt`.
- Keep raw/large dumps out of git (see `.gitignore`); small, redacted
  evidence only.
