# How to help

Anyone helping should be able to pick this up cold. If a step below is
unclear, that is a documentation bug — fix the doc or open a question in
`notes/questions.md`.

## Ways to contribute

1. **Run an experiment.** Copy `experiments/TEMPLATE.md` to
   `experiments/NNN-short-name.md`, fill it in as you go, and add a row to
   `experiments/README.md`.
2. **Answer a question.** Pick an open item in `notes/questions.md`, test it,
   and replace the question with the answer plus how you verified it.
3. **Improve setup docs.** If you hit a step that failed or confused you,
   record the exact command and exact error in
   `docs/05-troubleshooting.md`, then document the fix that worked.
4. **Review safety.** Check that no experiment points NOCA at a real machine
   or real data. Flag anything that does.

## Experiment log standard

Every experiment file states:

- Goal in one sentence
- NOCA release tag and operator OS (exact versions)
- Mode: Lite, Native, or Codex
- Target: disposable VM name/type (never a personal machine)
- Exact commands run, in order
- What actually happened, including failures and exact error text
- Evidence: screenshot/trace/log files in `artifacts/`, or "none captured"
- What we learned and the next question

## What never goes in this repo

- API keys, tokens, passwords, bearer credentials, CA private keys
- Personal files, work/client data, screenshots showing private information
- Model-provider billing details beyond "this run cost about $X" if known

If a secret is ever committed by accident: stop, rotate/revoke it with the
provider first, then clean the repo history. Deleting the file is not enough.

## Suggested workflow if this becomes a GitHub repo

- One branch per experiment or doc fix; small pull requests.
- Issue labels: `setup`, `lite-mode`, `native-mode`, `question`, `safety`,
  `docs`.
- Nobody merges their own safety-rule changes without a second pair of eyes.
