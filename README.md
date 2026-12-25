# Opensky — Companion Episode Files (`@rdmdev`)

This folder holds the scripts, sample workflows, and verification notes from the Dr RDM YouTube video on [saadkamal/opensky](https://github.com/saadkamal/opensky) (MIT License, v0.9.14).

Opensky is a free desktop agent for Windows, macOS, and Linux. You can control apps by voice or text, keep speech recognition on your own machine, or run a 1.9 GB local vision model (`Qwen3-VL 2B`) offline. It replaces paid desktop-agent plans like OpenAI Skydive (`$100–$500/mo` ChatGPT Pro after the January 2, 2027 holiday trial ends).

## Verified on Windows (2026-12-25)

Tested on Node `v24.21.0` (Windows x64) against `v0.9.14`:

- `node scripts/check-lockfile.js`: passed
- `npm ci --ignore-scripts`: 270 packages added, 0 vulnerabilities
- `npm run check`: Prettier clean, **1,586 passed, 0 failed, 8 skipped** (1,594 total, 37.5s)
- `Opensky-0.9.14-win-x64.zip` SHA-256 matched upstream `SHA256SUMS` (`ede7d1b64c2851ca7d71f6139f91650d559d54788ee2ea1ff247433705dd3606`)
- Authenticode signature (`Valid`, `CN=Monstar Lab Pte Ltd, O=Monstar Lab Pte Ltd, L=Singapore, C=SG`):
  - `Opensky.exe` (239.18 MB)
  - `opensky-controls.exe` (0.03 MB)
  - `llama-server.exe` (12.45 MB)
  - `whisper-server.exe` (2.84 MB)
  - Bundled multilingual Whisper weights: `ggml-base-q5_1.bin` (56.94 MB)

## Quick Start

### Option 1: Signed Installer (Recommended)

Download the v0.9.14 release for your OS from [GitHub Releases](https://github.com/saadkamal/opensky/releases/tag/v0.9.14). On first launch, press **Decide later** to try local commands like `label Hello` and `open downloads` without an account.

### Option 2: Build From Source

```sh
git clone https://github.com/saadkamal/opensky.git
cd opensky
node scripts/check-lockfile.js
npm ci --ignore-scripts
npm start
```

## Published Benchmarks & API Cost Notes (Upstream Docs)

- Local `scroll down` shortcut (macOS M3 Max, bundled Whisper): **266 ms** median, zero screenshots, zero API calls.
- Local `label` command: **7.7 ms** median (p95: **10.1 ms**).
- Offline `Qwen3-VL 2B` (Ollama): **1.14 s** median, 7/7 controls hit in the author's test set.
- Regular API usage estimate (30 short voice commands/hour):
  - DeepSeek V4.1 Flash (off-peak): `$0.02/hr`
  - OpenAI Realtime mini: `$0.22/hr`
  - OpenRouter Gemini 4 Neon: `$0.55/hr`
  - Gemini Live (10 min sharing): `$0.95/hr` (or `$5.02/hr` left open all hour)

## Files in This Bundle

- `scripts/verify_opensky_windows.ps1` — runs the lockfile check, offline test suite, and Authenticode signature checks.
- `workflows/sample_workflows.json` — three copy-paste local Opensky workflows (`find-text`, `advance`, `select-view`).

## Privacy Checklist

- Check **Settings → Voice** before speaking so you know whether audio stays local or streams to a cloud model.
- Turn on **Settings → More → One window only** and type `use this window` to lock capture to one app.
- For banking, email, or admin windows, set **Settings → Ask before** to **Every click and keystroke**.

## Early Caveats to Check

- Live streaming (`Gemini Live`) samples roughly 1 frame per second and streams audio/video during silence.
- Linux builds do not bundle Whisper yet, and Wayland/Hyprland do not support `show numbers`.
- A web page can still give a dangerous button a harmless label, so keep approval prompts enabled for sensitive apps.

These may already change in newer releases. Check [saadkamal/opensky](https://github.com/saadkamal/opensky) for the latest status.

## Links

- Upstream repo: https://github.com/saadkamal/opensky
- Dr RDM on X (AI news & practical guides): https://x.com/rdmnad
- Channel: Dr RDM (`@rdmdev`)
