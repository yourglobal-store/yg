#!/bin/sh
# Installs yg, the yourglobal.store command line, from its GitHub releases.
#
#   curl -fsSL https://github.com/yourglobal-store/yg/releases/latest/download/install.sh | sh
#
# YG_VERSION=0.1.0 installs that version instead of the latest; YG_INSTALL_DIR sets where yg goes
# (default ~/.local/bin). The download is checked against the release's SHA256SUMS before it is installed.
set -eu

repo="yourglobal-store/yg"
dir="${YG_INSTALL_DIR:-$HOME/.local/bin}"

case "$(uname -s)" in
  Linux) os=linux ;;
  Darwin) os=darwin ;;
  *) echo "yg: this installer is for Linux and macOS; on Windows, download yg_windows_amd64.zip from https://github.com/$repo/releases" >&2; exit 1 ;;
esac
case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  arm64 | aarch64) arch=arm64 ;;
  *) echo "yg: no build for $(uname -m); see https://github.com/$repo/releases" >&2; exit 1 ;;
esac

if [ -n "${YG_VERSION:-}" ]; then
  base="https://github.com/$repo/releases/download/v${YG_VERSION#v}"
else
  base="https://github.com/$repo/releases/latest/download"
fi
asset="yg_${os}_${arch}.tar.gz"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL -o "$tmp/$asset" "$base/$asset"
curl -fsSL -o "$tmp/SHA256SUMS" "$base/SHA256SUMS"

want=$(awk -v a="$asset" '$2 == a { print $1 }' "$tmp/SHA256SUMS")
if command -v sha256sum >/dev/null 2>&1; then
  got=$(sha256sum "$tmp/$asset" | awk '{ print $1 }')
else
  got=$(shasum -a 256 "$tmp/$asset" | awk '{ print $1 }')
fi
if [ -z "$want" ] || [ "$want" != "$got" ]; then
  echo "yg: $asset does not match SHA256SUMS; nothing was installed" >&2
  exit 1
fi

tar -xzf "$tmp/$asset" -C "$tmp" yg
mkdir -p "$dir"
mv "$tmp/yg" "$dir/yg"
chmod 755 "$dir/yg"
"$dir/yg" version
case ":$PATH:" in
  *":$dir:"*) ;;
  *) echo "Add $dir to your PATH to run yg from anywhere." ;;
esac
