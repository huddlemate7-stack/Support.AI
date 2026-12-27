# Support.AI — local-first cross-platform starter

Support.AI is a privacy-oriented copilot starter. It has no accounts, credits, subscriptions, hourly metering, analytics, or cloud AI dependency.

## Current build status (0.1.0)

Implemented:
- Responsive assistant UI for desktop and mobile browsers
- Session list, chat history, local browser storage
- Ollama-compatible local chat endpoint configuration
- Local notes, transcript text capture, export session
- Browser speech-recognition adapter where supported
- No application-side billing or credit system

Not yet implemented / not production-ready:
- Native Windows/macOS installers and Android/iOS packages
- Bundled on-device LLM runtime and model downloads
- Native microphone capture and offline speech recognition on every platform
- Reliable PDF/DOCX parsing, OCR, screen/context analysis
- Native floating-window/overlay integrations
- App signing, notarization, store packaging, accessibility and security audits

This is a source starter, not a finished installer. It has not been compiled or tested in this environment.

## Run locally

Requirements: Node.js 20+.

```bash
npm install
npm run dev
```

Open the local Vite URL printed in the terminal.

## Local AI (desktop development)

1. Install Ollama from https://ollama.com
2. In a terminal: `ollama pull qwen2.5:3b`
3. Start Ollama.
4. In Support.AI Settings, set endpoint to `http://127.0.0.1:11434` and model to `qwen2.5:3b`.
5. If the browser blocks requests due to CORS, configure Ollama's allowed origins for the local development origin and restart Ollama.

The app sends chat requests only to the endpoint you configure. It does not fall back to a cloud provider. Do not expose an unauthenticated local model endpoint to the public internet.

## Cross-platform production architecture

Recommended next engineering phase:
- Shared UI: Flutter or React Native + native desktop shell
- Desktop local inference: llama.cpp bundled or Ollama as an optional external runtime
- Android/iOS inference: llama.cpp compiled for each platform with model files stored in app-private storage
- Speech: whisper.cpp compiled per target platform
- Local persistence: SQLite with OS-protected storage for sensitive content
- Desktop overlay: opt-in, visible, user-controlled always-on-top window; never designed to bypass proctoring or hide unauthorized assistance
- Mobile: visible foreground assistant; platform restrictions apply to overlays and background microphone capture

## No-charge promise

The source contains no credit counter, subscription checks, hourly billing, or mandatory hosted API. Local model use has no per-hour provider fee. Hardware, electricity, storage, optional distribution accounts, and any separately chosen services may still have costs. Apple Developer Program membership may be required for distributing signed iOS apps; Google Play and desktop signing/distribution can also have separate requirements.

## Project layout

- `src/App.tsx` — application UI and local chat workflow
- `src/style.css` — responsive dark interface
- `src/main.tsx` — app entry point


## One-command setup scripts

### Windows
1. Extract the ZIP.
2. Open PowerShell in the extracted `SupportAI` folder.
3. Run: `Set-ExecutionPolicy -Scope Process Bypass`
4. Run: `.\scripts\setup-windows.ps1`
5. Start: `.\scripts\run-windows.ps1`

### macOS
1. Extract the ZIP and open Terminal in the `SupportAI` folder.
2. Run: `chmod +x scripts/setup-macos.sh`
3. Run: `./scripts/setup-macos.sh`
4. Start: `npm run dev`

These scripts prepare the web development build and optionally download the local Ollama model. They do not create signed native installers.
