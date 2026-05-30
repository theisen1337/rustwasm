# Rust 2D → WASM → GitHub Pages

A bouncing-balls 2D demo written in Rust with [macroquad](https://github.com/not-fl3/macroquad), compiled to WebAssembly and deployed on GitHub Pages.

## Prerequisites

- [Rust](https://rustup.rs/) (stable)
- WASM target: `rustup target add wasm32-unknown-unknown`
- A static file server (optional): `cargo install basic-http-server` — or use Python

## Local development

```powershell
.\run-local.ps1              # dev build + serve
.\run-local.ps1 -Release     # release build + serve (matches CI)
.\run-local.ps1 -BuildOnly   # build only
```

Or double-click `run-local.bat`. Open http://127.0.0.1:8080 — click to add balls, press ESC to remove the last one.

After code changes, stop the server (Ctrl+C) and run again to rebuild.

## Build for production

```powershell
.\build.ps1 -Release
```

Output goes to `dist/` (`index.html` + `rust_to_web.wasm`).

## Deploy to GitHub Pages

1. Create a GitHub repo named **`rust_to_web`** (or rename as needed).
2. Push this project to the `main` branch.
3. In the repo: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
4. The workflow in `.github/workflows/deploy.yml` builds and deploys on every push.

Your site will be at: `https://<username>.github.io/rust_to_web/`

## Why not Trunk?

Macroquad uses its own WASM loader (`mq_js_bundle.js`), not wasm-bindgen. Trunk's bundler produces wasm-bindgen glue that macroquad cannot run. This project uses macroquad's official build path instead: `cargo build --target wasm32-unknown-unknown`.

## Project layout

```
├── src/main.rs          # 2D game logic (macroquad)
├── index.html           # Browser entry (mq_js_bundle.js loader)
├── build.ps1            # Build WASM → dist/
├── run-local.ps1        # Build + local server
├── Cargo.toml
└── .github/workflows/   # CI deploy
```
