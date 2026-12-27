$ErrorActionPreference = "Stop"
if (-not (Test-Path "node_modules")) { npm install }
if ($LASTEXITCODE -ne 0) { throw "npm install failed." }
Write-Host "Starting Support.AI. Open the local URL shown below." -ForegroundColor Cyan
npm run dev
