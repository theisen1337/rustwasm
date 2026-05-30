# Build WASM and copy assets to dist/
param(
    [switch]$Release
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$target = "wasm32-unknown-unknown"
if ($Release) {
    Write-Host "Building WASM (release)..." -ForegroundColor Cyan
    cargo build --target $target --release
    $wasmSrc = "target/$target/release/rust_to_web.wasm"
} else {
    Write-Host "Building WASM (dev)..." -ForegroundColor Cyan
    cargo build --target $target
    $wasmSrc = "target/$target/debug/rust_to_web.wasm"
}

if (-not (Test-Path $wasmSrc)) {
    Write-Error "WASM output not found at $wasmSrc"
}

New-Item -ItemType Directory -Force -Path dist | Out-Null
Copy-Item $wasmSrc dist/rust_to_web.wasm -Force
Copy-Item index.html dist/index.html -Force

Write-Host "Built dist/rust_to_web.wasm" -ForegroundColor Green
