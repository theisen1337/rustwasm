# Local dev / pre-push test runner for the Rust WASM app.
#
# Usage:
#   .\run-local.ps1              Dev build + serve
#   .\run-local.ps1 -Release     Release build + serve (matches GitHub Pages CI)
#   .\run-local.ps1 -BuildOnly   Build only, no server

param(
    [switch]$Release,
    [switch]$BuildOnly
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Ensure-Prerequisites {
    $wasmTarget = rustup target list --installed 2>$null | Select-String "wasm32-unknown-unknown"
    if (-not $wasmTarget) {
        Write-Host "Adding wasm32-unknown-unknown target..."
        rustup target add wasm32-unknown-unknown
    }
}

function Start-StaticServer {
    param([string]$Root, [int]$Port)

    if (Get-Command basic-http-server -ErrorAction SilentlyContinue) {
        Write-Host "Serving with basic-http-server..." -ForegroundColor DarkGray
        basic-http-server -a 127.0.0.1 -p $Port $Root
        return
    }

    if (Get-Command python -ErrorAction SilentlyContinue) {
        Write-Host "Serving with python -m http.server..." -ForegroundColor DarkGray
        Push-Location $Root
        try {
            python -m http.server $Port --bind 127.0.0.1
        } finally {
            Pop-Location
        }
        return
    }

    Write-Error "No static server found. Install one with: cargo install basic-http-server"
}

Ensure-Prerequisites

if ($Release) {
    & "$PSScriptRoot\build.ps1" -Release
} else {
    & "$PSScriptRoot\build.ps1"
}

if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if ($BuildOnly) { exit 0 }

$url = "http://127.0.0.1:8080/"
Write-Host ""
Write-Host "Open $url" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop." -ForegroundColor DarkGray

Start-Process $url
Start-StaticServer -Root (Join-Path $PSScriptRoot "dist") -Port 8080
