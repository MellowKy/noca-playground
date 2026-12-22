# 03 — Native mode (model drives)

Only after Lite mode makes sense. Native mode is where the planner /
executor / assessor loop runs autonomously in the sandbox, with tool
approvals and completion assessment.

Status: **planned, not yet run.**

## Cost and credential rules

- Model calls may cost money. Decide a spend cap with the group before the
  first Native run and record actual cost in the experiment log.
- The API key lives on the operator host / router side only. Never put it
  in the sandbox, the VM, this repo, or a screenshot.
- Both models must support Chat Completions and forced tool calls; the
  general model must also accept screenshots. The same model can fill both
  routes if it meets those requirements.

## Configure model routes (from the quickstart)

The quickstart uses NVIDIA's public endpoint
`https://integrate.api.nvidia.com`. Run each block separately:

```bash
read -r -s -p 'NVIDIA API key: ' NVIDIA_API_KEY
export NVIDIA_API_KEY
read -r -p 'Planning model ID: ' PLANNING_MODEL
read -r -p 'Vision-capable general model ID: ' GENERAL_MODEL

noca router provider create --name docs-nvidia --type nvidia \
  --base-url https://integrate.api.nvidia.com --from-existing
noca router route add --alias noca/planning --provider docs-nvidia \
  --model "$PLANNING_MODEL" --timeout 600
noca router route add --alias noca/general --provider docs-nvidia \
  --model "$GENERAL_MODEL" --timeout 600

noca router start
noca router status
noca router route list
```

If those names already exist in your config, inspect first and use
`provider update` / `route update` instead of recreating.

## First Native task: read-only

```bash
noca task start docs-native --task-id docs-screenshot-1 \
  --query 'Take a screenshot of the current desktop and describe what is visible. Do not interact with applications or change files on the target.'
noca task status docs-native --task-id docs-screenshot-1
noca task events docs-native --task-id docs-screenshot-1 --limit 100
noca task result docs-native --task-id docs-screenshot-1
```

A successful start command does not mean the task completed. Compare the
agent's description with the desktop you can see, and inspect the recorded
events behind the answer.

## Approvals

Approvals stay enabled. If a task waits for input:

```bash
noca task feedback list docs-native --task-id docs-screenshot-1
read -r -p 'Approval request ID: ' REQUEST_ID
noca task respond docs-native --task-id docs-screenshot-1 \
  --request-id "$REQUEST_ID" --decision approve
noca task start docs-native --task-id docs-screenshot-1
```

Resume without `--query`. For a question instead of an approval, respond
with `--message 'your answer'`. Use a new task ID for each new experiment.
