# Agent Zero — Windows 11

Full instructions are in **[Agent-Zero-Windows-Master-Guide.pdf](Agent-Zero-Windows-Master-Guide.pdf)**.
The scripts below automate the main steps from that guide.

![cover](cover.png)

## Prerequisites

- Windows 11 with permission to install software, and CPU virtualization enabled.
- **Docker Desktop** (WSL2 engine). Optional: **Ollama** for the free local model path.

```powershell
winget install --id Docker.DockerDesktop -e
winget install --id Ollama.Ollama -e      # optional, only for the local Qwen path
```

Start Docker Desktop and wait until the status reads **Engine running** before using the scripts.

## Quick start

Open **PowerShell** in the `scripts` folder and run:

```powershell
# 1) one-time deploy (creates the agent-zero container, data in volume a0_usr)
./scripts/deploy-agent-zero.ps1

# 2) everyday start / stop
./scripts/start-agent-zero.ps1
./scripts/stop-agent-zero.ps1
```

Then open **http://localhost:5080** and configure a model provider in the dashboard
(Settings → Models). The dashboard is local-only and not exposed to the internet.

> If a script is blocked by execution policy, run PowerShell as your user and use:
> `powershell -ExecutionPolicy Bypass -File .\scripts\deploy-agent-zero.ps1`

## Scripts

| Script | What it does |
| --- | --- |
| `deploy-agent-zero.ps1` | One-time: create the `agent-zero` container on `127.0.0.1:5080`. |
| `start-agent-zero.ps1`  | Start the container and open the dashboard. |
| `stop-agent-zero.ps1`   | Stop the container (data kept in volume `a0_usr`). |
| `backup-agent-zero.ps1` | Archive the `a0_usr` volume to `C:\AgentZeroBackups`. |
| `update-agent-zero.ps1` | Pull the latest image and recreate the container, keeping your data. |

## Model options (see the guide for full steps)

- **Codex / ChatGPT account** — connect under *Your AI accounts* in the dashboard; leave the API key blank.
- **Free local Qwen 3B** — `ollama pull qwen2.5-coder:3b`, then in Agent Zero set the Ollama provider
  with endpoint `http://host.docker.internal:11434`.

## Safety

Keep the dashboard on `127.0.0.1`, don't mount the whole disk or the Docker socket into the agent,
require approval for impactful tool actions, and only test systems you own or may administer.
