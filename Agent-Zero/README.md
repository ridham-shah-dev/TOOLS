<div align="center">

# Agent Zero — Master Guide & Deployment Kit

**Self-hosted AI agent on Docker, with local or account-backed models and scoped MCP tools.**

Windows 11 • Ubuntu/Linux • Docker • Codex/ChatGPT • Ollama (Qwen 3B) • MCP • Kali lab

</div>

---

This repository collects everything needed to install, run and maintain **Agent Zero** on either
**Windows 11** or **Ubuntu/Linux**: a full written field guide for each platform plus ready-to-run
deployment scripts.

## Structure

```
Agent-Zero/
├── Windows/
│   ├── Agent-Zero-Windows-Master-Guide.pdf   full Windows 11 field guide
│   ├── cover.png
│   └── scripts/                              PowerShell deploy / start / stop / backup / update
└── Linux/
    ├── Agent-Zero-Linux-Master-Guide.pdf     full Ubuntu/Linux field guide
    ├── cover.png
    ├── docker-compose.yml                    one-command deployment
    └── scripts/                              bash deploy / start / stop / backup / update
```

## Pick your platform

- **Windows 11** → open [`Windows/`](Windows/) and read its `README.md`, then the guide PDF.
- **Ubuntu / Linux (desktop or VPS)** → open [`Linux/`](Linux/) and read its `README.md`, then the guide PDF.

## What you get in both guides

- Hardware and prerequisites (Docker, WSL2 on Windows), step by step.
- Deploying the `agent-zero` container with its data on a persistent Docker volume.
- Two model paths: an **account-backed** provider (Codex/ChatGPT) **or** a **free local** Qwen 3B
  model via Ollama — no per-token API fees.
- A **safe, scoped** approach to MCP tools and a Kali Linux learning lab (no unrestricted command
  execution).
- Daily operations, backups, upgrades, troubleshooting, and a command reference.

## Safety

Agent Zero is a powerful autonomous agent. Keep the dashboard bound to `127.0.0.1`, require human
approval for impactful tool actions, and only run experiments against systems you own or are
explicitly authorized to administer. Each guide has a full security checklist.

## Credits

Agent Zero is an open-source project — this repository is a guide and deployment kit that runs the
official `agent0ai/agent-zero` Docker image. Official project: https://github.com/agent0ai/agent-zero
