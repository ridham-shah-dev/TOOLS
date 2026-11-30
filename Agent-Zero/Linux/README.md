# Agent Zero — Ubuntu / Linux

Full instructions are in **[Agent-Zero-Linux-Master-Guide.pdf](Agent-Zero-Linux-Master-Guide.pdf)**.
The `docker-compose.yml` and scripts below automate the main steps from that guide.

![cover](cover.png)

## Prerequisites

Install Docker (Ubuntu example):

```bash
sudo apt update
sudo apt install -y ca-certificates curl git docker.io
sudo systemctl enable --now docker
sudo docker run --rm hello-world   # optional check
```

> For a newer Docker than Ubuntu ships, follow Docker's official apt repository instructions instead.

## Quick start

From this `Linux/` folder:

```bash
# one command — starts Agent Zero on 127.0.0.1:5080
docker compose up -d
```

or use the helper scripts:

```bash
./scripts/deploy-agent-zero.sh     # first time
./scripts/start-agent-zero.sh
./scripts/stop-agent-zero.sh
```

Then open **http://localhost:5080** and configure a model provider in the dashboard.

### Running on a VPS

The dashboard stays on loopback. From your laptop, tunnel in over SSH and open it locally:

```bash
ssh -N -L 5080:127.0.0.1:5080 ubuntu@YOUR_SERVER_IP
# keep this open, then browse http://localhost:5080 on the laptop
```

## Free local model (optional)

Start the bundled Ollama service and pull Qwen 3B:

```bash
docker compose --profile local-ai up -d
docker exec ollama ollama pull qwen2.5-coder:3b
```

In Agent Zero set the Ollama provider with **Base URL `http://ollama:11434`** (no API key). Ollama's
API is never published to your network — Agent Zero reaches it over the private `agentzero-net`.

## Scripts

| Script | What it does |
| --- | --- |
| `deploy-agent-zero.sh` | First-time start via `docker compose up -d`. |
| `start-agent-zero.sh`  | Start the containers. |
| `stop-agent-zero.sh`   | Stop them (data kept in volume `a0_usr`). |
| `backup-agent-zero.sh` | Archive the `a0_usr` volume (default `~/AgentZeroBackups`). |
| `update-agent-zero.sh` | Pull the latest image and recreate, keeping your data. |

Make them executable if needed: `chmod +x scripts/*.sh`

## Safety

Keep the dashboard on `127.0.0.1` (use the SSH tunnel for remote access), require human approval for
impactful tool actions, keep MCP tools scoped and read-only to start, and only test systems you own
or are authorized to administer.
