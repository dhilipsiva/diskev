set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --list

check:
    cargo check --locked

test:
    cargo test --locked

build:
    cargo build --locked

run *args:
    @cargo run --locked -- "$@"
