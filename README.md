# Rust 2D → WASM → GitHub Pages

A bouncing-balls 2D demo written in Rust with [macroquad](https://github.com/not-fl3/macroquad), compiled to WebAssembly and deployed on GitHub Pages via [Trunk](https://trunkrs.dev/).

## Prerequisites

- [Rust](https://rustup.rs/) (stable)
- WASM target: `rustup target add wasm32-unknown-unknown`
- [Trunk](https://trunkrs.dev/): `cargo install trunk --locked`

## Local development

```powershell
.\run-local.ps1              # dev server with hot reload
.\run-local.ps1 -Release     # production build + serve (matches CI)
.\run-local.ps1 -BuildOnly   # build release only, no server
```

Or double-click `run-local.bat`. Open http://127.0.0.1:8080 — click to add balls, press ESC to remove the last one.

## Build for production

```bash
trunk build --release
```

Output goes to `dist/`.

## Deploy to GitHub Pages

1. Create a GitHub repo named **`rust_to_web`** (or update `public_url` in `Trunk.toml` to match your repo name).
2. Push this project to the `main` branch.
3. In the repo: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
4. The workflow in `.github/workflows/deploy.yml` builds and deploys on every push to `main`.

Your site will be at: `https://<username>.github.io/rust_to_web/`

## Project layout

```
├── src/main.rs          # 2D game logic (macroquad)
├── index.html           # Trunk entry point
├── Trunk.toml           # Build config (public_url for GitHub Pages)
├── Cargo.toml
└── .github/workflows/   # CI deploy
```
