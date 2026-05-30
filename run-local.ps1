# Local dev / pre-push test runner for the Rust WASM app.
#
# Usage:
#   .\run-local.ps1              Dev server with hot reload
#   .\run-local.ps1 -Release     Production build + serve (matches GitHub Pages CI)
#   .\run-local.ps1 -BuildOnly   Build release only (smoke test, no server)

param(
    [switch]$Release,
    [switch]$BuildOnly
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

# Trunk rejects NO_COLOR=1 on Windows; clear it if set.
Remove-Item Env:NO_COLOR -ErrorAction SilentlyContinue

function Ensure-Prerequisites {
    if (-not (Get-Command trunk -ErrorAction SilentlyContinue)) {
        Write-Error "Trunk not found. Install with: cargo install trunk --locked"
    }

    $wasmTarget = rustup target list --installed 2>$null | Select-String "wasm32-unknown-unknown"
    if (-not $wasmTarget) {
        Write-Host "Adding wasm32-unknown-unknown target..."
        rustup target add wasm32-unknown-unknown
    }
}

Ensure-Prerequisites

if ($BuildOnly) {
    Write-Host "Building release (same as GitHub Actions)..." -ForegroundColor Cyan
    trunk build --release
    exit $LASTEXITCODE
}

if ($Release) {
    Write-Host "Building release (same as GitHub Actions)..." -ForegroundColor Cyan
    trunk build --release
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    Write-Host ""
    Write-Host "Serving production build at http://127.0.0.1:8080/rust_to_web/" -ForegroundColor Green
    Write-Host "Press Ctrl+C to stop." -ForegroundColor DarkGray
    trunk serve --release --open
} else {
    Write-Host "Starting dev server at http://127.0.0.1:8080" -ForegroundColor Green
    Write-Host "Press Ctrl+C to stop." -ForegroundColor DarkGray
    trunk serve --open
}
