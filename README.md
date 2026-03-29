# new-bevy-game

A shell script to bootstrap a new [Bevy](https://bevy.org) game project with all recommended setup applied.

## What it does

Creates a new Cargo project and configures it with:

- Bevy dependency with `dynamic_linking` for faster dev builds
- `log` dependency with compile-time level filtering
- Optimized `[profile.dev]` and `[profile.release]` settings
- `wasm-release` profile for web builds
- `rust-toolchain.toml` pinned to nightly
- `.cargo/config.toml` with [Cranelift](https://github.com/rust-lang/rustc_codegen_cranelift) codegen for ~30% faster compilation

## Prerequisites

- [Rust](https://www.rust-lang.org/learn/get-started) (latest stable or nightly)
- The Cranelift nightly component:

```bash
rustup component add rustc-codegen-cranelift-preview --toolchain nightly
```

## Install

```bash
git clone https://github.com/yourusername/new-bevy-game
cd new-bevy-game
./install.sh
```

This copies the script to `~/.local/bin`. Pass a custom directory as an argument:

```bash
./install.sh /usr/local/bin
```

## Usage

```bash
new-bevy-game my-game
cd my-game
cargo run
```
