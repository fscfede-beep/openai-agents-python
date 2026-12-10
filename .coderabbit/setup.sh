#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

if ! uv_bin=$(command -v uv); then
    # Match the CI version and avoid relying on a login shell or mise's install paths.
    installer=$(mktemp)
    trap 'rm -f -- "$installer"' EXIT
    curl --fail --silent --show-error --location https://astral.sh/uv/0.11.14/install.sh -o "$installer"
    UV_UNMANAGED_INSTALL="$HOME/.local/bin" sh "$installer"
    uv_bin="$HOME/.local/bin/uv"
fi

# Use a Python version available in CodeRabbit environments and covered by CI.
"$uv_bin" sync --frozen --python 3.13 --all-extras --all-packages --group dev
