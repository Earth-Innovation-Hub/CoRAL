#!/usr/bin/env bash
# Clone/update digital-twin packs and apply sparse checkouts.
# boat  -> digital-twins/otter   (Heron ASV / Tempe boat twin)
# xudrone -> digital-twins/udrone (CoRAL aquatic pair: otter_k + xudrone)
set -euo pipefail
cd "$(dirname "$0")/.."

git submodule sync --recursive
git submodule update --init --depth 1 sources/boat sources/xudrone

git -C sources/boat sparse-checkout init --cone
git -C sources/boat sparse-checkout set otter

git -C sources/xudrone sparse-checkout init --cone
git -C sources/xudrone sparse-checkout set udrone

echo "sources/boat    -> $(git -C sources/boat rev-parse --short HEAD)  (otter/)"
echo "sources/xudrone -> $(git -C sources/xudrone rev-parse --short HEAD)  (udrone/)"
ls -la sources/boat/otter sources/xudrone/udrone | head
