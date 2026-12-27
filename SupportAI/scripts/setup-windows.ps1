$ErrorActionPreference = "Stop"
Write-Host "=== Support.AI Windows setup ===" -ForegroundColor Cyan
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  throw "Node.js 20+ is required. Install from https://nodejs.org/ and rerun this script."
}
if (-not (Get-Command npm -ErrorAction SilentlyContinue)) { throw "npm was not found. Reinstall Node.js." }
$nodeVersion = (node -v).Trim()
Write-Host "Node.js: $nodeVersion"
npm install
if ($LASTEXITCODE -ne 0) { throw "npm install failed. Check internet access and rerun." }
if (Get-Command ollama -ErrorAction SilentlyContinue) {
  Write-Host "Ollama found. Pulling default local model qwen2.5:3b..." -ForegroundColor Green
  ollama pull qwen2.5:3b
} else {
  Write-Host "Ollama not found. Install it from https://ollama.com/download/windows" -ForegroundColor Yellow
}
Write-Host "Setup finished. Run .\scripts\run-windows.ps1" -ForegroundColor Green
