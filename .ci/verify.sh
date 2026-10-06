#!/usr/bin/env bash
# Ports .github/workflows/rust.yml verbatim, plus fmt/clippy.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo "--- fmt"
cargo fmt --all -- --check

echo "--- clippy"
cargo clippy --workspace --all-targets -- --deny warnings

echo "--- release build matrix (CI verbatim)"
cargo build --release --verbose --package swayipc-types
cargo build --release --verbose --package swayipc
cargo build --release --verbose --package swayipc-async
cargo build --release --verbose --package command_loop
cargo build --release --verbose --package command_loop_async_std
cargo build --release --verbose --package event_printer
cargo build --release --verbose --package event_printer_tokio
cargo build --release --verbose --package hovered_window
cargo build --release --verbose --package hovered_window_futures_lite
