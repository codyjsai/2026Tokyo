# System Inventory

> Last Updated: 2026-02-06
> This document maintains a comprehensive list of the system environment, AI models, and OpenClaw components. Aria will update this file when new tools or models are installed.

## 🖥️ Core System Environment
| Component | Version | Description |
| :--- | :--- | :--- |
| **OS** | Ubuntu 24.04.3 LTS | (Noble Numbat) running on ARM64 architecture |
| **Kernel** | 6.14.0-1018-oracle | Oracle Cloud optimized kernel |
| **Node.js** | v25.5.0 | JavaScript runtime |
| **npm** | 11.8.0 | Package manager |
| **Bun** | 1.3.8 | Fast all-in-one JavaScript runtime |
| **Python** | 3.14.2 | Python programming language |
| **Go** | go1.25.6 | Go programming language |

## 🧠 AI Infrastructure

### Ollama Models (Local Inference)
*Running at `http://127.0.0.1:11434`*
| Model Name | ID | Size | Description |
| :--- | :--- | :--- | :--- |
| **qwen2.5:7b** | `845dbda0ea48` | 4.7 GB | General purpose 7B model (Qwen 2.5) |
| **qwen2.5:14b** | `7cdf5a0187d5` | 9.0 GB | Larger general purpose 14B model (Qwen 2.5) |
| **nomic-embed-text** | `0a109f422b47` | 274 MB | Embedding model for semantic search |

### QMD Models (OpenClaw Memory Backend)
*Stored in `~/.cache/qmd/models/`*
| Model File | Size | Role | Description |
| :--- | :--- | :--- | :--- |
| **qmd-query-expansion** | 1.2 GB | **Query Expansion** | `1.7B-q4_k_m` (based on Qwen 3). Expands search queries semantically. |
| **qwen3-reranker** | 610 MB | **Reranking** | `0.6b-q8_0`. Re-orders search results by relevance. |
| **embeddinggemma** | 314 MB | **Embedding** | `300M-Q8_0`. Creates vector embeddings for documents. |

## 🌐 Browser Sandbox (Docker)
| Component | Value |
| :--- | :--- |
| **Image** | `ghcr.io/canyugs/openclaw-sandbox-browser:21edb72` |
| **Endpoint** | `http://127.0.0.1:9222` |
| **Browser** | Chromium 144.0.7559.109 |
| **Startup Script** | `/usr/local/bin/openclaw-sandbox-browser` |
| **Status** | Running (Docker container) |

## 🧰 Troubleshooting Playbooks

### Sandbox Browser CDP 連線失敗（attach-only / profile 對不上）
**症狀**：`browser status` 顯示 `cdpReady: false` 或回報 port 被占用、連不到。

**快速檢查**
1) `docker ps` 確認 `openclaw-sandbox-browser` 在跑，且有 `9222` 映射
2) `browser status` 確認 profile 的 `cdpUrl`

**修正流程**
1) 若 CDP 指向錯誤或是 host 連不到：將 `browser.profiles.remote.cdpUrl` 改為 Docker bridge IP
   - `http://172.17.0.1:9222`
2) `openclaw gateway restart`
3) 用 `browser open` + 截圖確認是否可操作（例如開 Google）

> 備註：VNC/noVNC 端口通常為 `5900/6080`；CDP 預設 `9222`。

## 🛠️ System Tools
| Tool | Version | Source |
| :--- | :--- | :--- |
| **ffmpeg** | 8.0.1 | Linuxbrew |
| **git** | 2.43.0 | System |
| **gh (GitHub CLI)** | 2.86.0 | Linuxbrew |
| **curl** | 8.5.0 | System |
| **wget** | 1.21.4 | System |
| **Ollama** | 0.15.4 | Direct install |

## 🦞 OpenClaw Ecosystem

### Core
| Component | Version | Location |
| :--- | :--- | :--- |
| **OpenClaw CLI** | 2026.2.3-1 | `~/.npm-global/lib/node_modules/openclaw` |
| **Gateway** | 2026.2.3-1 | Running as systemd service `openclaw-gateway` |

### Installed Global Tools (NPM)
| Package | Version | Description |
| :--- | :--- | :--- |
| **@steipete/bird** | 0.8.0 | X/Twitter CLI tool |
| **@steipete/oracle** | 0.8.5 | Oracle Cloud CLI wrapper / skill |
| **clawhub** | 0.5.0 | Skill package manager |
| **mcporter** | 0.7.3 | Model Context Protocol (MCP) bridge |
| **qmd** | (via Bun) | Quantum Memory Database CLI (Symlinked in `~/.bun/bin`) |

### Custom Skills (Aria's Creations)
*Stored in `~/.openclaw/skills/` (Safe from updates)*
| Skill Name | Path | Description |
| :--- | :--- | :--- |
| **tw-stock-quote** | `~/.openclaw/skills/twse-stock` | Fetches Taiwan stock daily quotes (TWSE with TPEX fallback) and prints a fixed-format post-market report via `scripts/quote.py`. |
| **google-ai-quota** | `~/.openclaw/skills/google-ai-quota` |[DO Not USE - Google ToS Issue] Checks Google AI model quota/availability (Gemini, Claude, GPT) via Cloud Code API. Shows remaining time until reset. |

### Available Skills (Built-in)
*Located in `~/.npm-global/lib/node_modules/openclaw/skills/`*
*   **Productivity**: `apple-notes`, `apple-reminders`, `bear-notes`, `gog` (Google Workspace), `notion`, `obsidian`, `things-mac`, `trello`
*   **Development**: `coding-agent`, `github`, `mcporter`, `skill-creator`, `tmux`
*   **Media/Fun**: `gifgrep`, `openai-image-gen`, `songsee`, `spotify-player`, `video-frames`, `camsnap`
*   **Social/Comms**: `bird` (X), `discord`, `himalaya` (Email), `imsg`, `slack`, `wacli` (WhatsApp), `voice-call`
*   **IoT/Hardware**: `blucli`, `eightctl`, `openhue`, `sonoscli`
*   **System/Util**: `1password`, `canvas`, `healthcheck`, `local-places`, `nano-pdf`, `weather`, `summarize`
*   **AI/Models**: `gemini`, `openai-whisper`, `openai-whisper-api`, `oracle` (LLM), `sherpa-onnx-tts`, `sag` (ElevenLabs TTS), `model-usage`

### Enabled Extensions/Plugins
*Based on `openclaw.json` and `extensions/` directory*
*   **Auth**: `google-antigravity-auth` (Active)
*   **Channels**: `telegram` (Active), `discord`, `slack`, `line`, `whatsapp`, `signal`, `msteams`, `matrix`, `mattermost`, `googlechat`, `imessage`
*   **Memory**: `memory-core`, `memory-lancedb` (QMD backend active)
