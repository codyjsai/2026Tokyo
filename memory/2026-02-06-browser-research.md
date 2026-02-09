# 2026-02-06 Research: openclaw-sandbox-browser & oracle

## Browser Sandbox Analysis (canyugs/openclaw-sandbox-browser)

### VNC / Remote Access
- **Ports**: 
  - `5900`: Raw VNC (requires VNC client)
  - `6080`: noVNC Web Interface (access via browser)
- **Activation**:
  - Must set `OPENCLAW_BROWSER_HEADLESS=0` to enable the virtual desktop.
  - Must map ports in docker run: `-p 5900:5900 -p 6080:6080`.
- **Password Setting**:
  - The image currently hardcodes `-nopw` in `/usr/local/bin/openclaw-sandbox-browser`.
  - **Workaround 1 (Config File)**: Mount a `.x11vncrc` file to `/tmp/openclaw-home/.x11vncrc` with the content `passwd MY_PASSWORD`.
  - **Workaround 2 (Runtime)**: `docker exec -it openclaw-sandbox-browser pkill x11vnc` and restart it manually with `-passwd`.
  - **Recommendation**: Add `VNC_PASSWORD` env var support to the startup script.

### Oracle Integration
- **Engine**: `oracle --engine browser` connects via Chrome DevTools Protocol (CDP).
- **Configuration**: 
  - OpenClaw is configured (`openclaw.json`) to use `http://127.0.0.1:9222`.
  - The container maps 9222 to the host, so `oracle` running on the host can reach it.
- **Workflow**: 
  - Start container with `-p 9222:9222 -p 6080:6080 -e OPENCLAW_BROWSER_HEADLESS=0`.
  - Open `http://localhost:6080` in your host browser to see the sandbox desktop.
  - Run `oracle --engine browser -p "task" --file "src/**"`.
  - You will see the browser in the VNC window navigating and interacting with ChatGPT/Gemini.

### Implementation Details
- **Caddy**: Acts as a reverse proxy for CDP to bypass Host header checks.
- **Xvfb**: Provides the virtual display `:1` for Chromium.
- **websockify**: Bridges VNC to WebSockets for noVNC.
- **Environment Vars**: Supports `OPENCLAW_BROWSER_*`, `MOLTBOT_BROWSER_*`, and `CLAWDBOT_BROWSER_*`.
