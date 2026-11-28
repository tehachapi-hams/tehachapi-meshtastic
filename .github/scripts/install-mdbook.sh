#!/usr/bin/env bash
set -euo pipefail

version=v0.5.4
archive="mdbook-$version-x86_64-unknown-linux-gnu.tar.gz"
sha256=3f28de05dafca9d0f2eab99c662116b0e37b89b1d96a08f8f430b9eeae958cd7
release_url="https://github.com/rust-lang/mdBook/releases/download/$version/$archive"
install_dir=$(mktemp -d "$RUNNER_TEMP/mdbook.XXXXXX")

curl --fail --silent --show-error --location --retry 3 \
  --output "$install_dir/$archive" "$release_url"
printf '%s  %s\n' "$sha256" "$install_dir/$archive" | sha256sum --check --strict
tar -xzf "$install_dir/$archive" -C "$install_dir" mdbook

"$install_dir/mdbook" --version
printf '%s\n' "$install_dir" >> "$GITHUB_PATH"
