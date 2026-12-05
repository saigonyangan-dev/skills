#!/usr/bin/env bash
# Install every skill under skills/ into ~/.agents/skills (DSH / X6 Harness).
# Removes eight previously separate skill folders first (exact names only).
#
# From a clone:
#   bash scripts/install.sh
# One-liner (downloads the main branch zip):
#   curl -fsSL https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install.sh | bash
set -euo pipefail

ZIP_URL="https://github.com/saigonyangan-dev/skills/archive/refs/heads/main.zip"
OLD_SKILLS=(
  product-design
  frontend-design
  ui-ux-pro-max
  ui-design
  ui-animation
  web-interface-guidelines
  typography-audit
  ui-verification
)

usage() {
  cat <<'EOF'
Usage: install.sh [--target DIR]

Install every skill in skills/<name>/ (each directory that contains SKILL.md)
into ~/.agents/skills, which DeepSeek Harness (DSH) and X6 Harness scan.

Before copying, removes these previously separate skill folders if they exist
under ~/.agents/skills (exact names only; other folders are left alone):
  product-design, frontend-design, ui-ux-pro-max, ui-design, ui-animation,
  web-interface-guidelines, typography-audit, ui-verification

  --target DIR   Install skills into DIR instead of ~/.agents/skills.
                 The eight old folders are still removed from ~/.agents/skills.
  -h, --help     Show this help.

From a git clone:  bash scripts/install.sh
One-liner:         curl -fsSL https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install.sh | bash
EOF
}

TARGET=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      if [[ $# -lt 2 || -z "${2:-}" ]]; then
        echo "install.sh: --target needs a directory" >&2
        exit 1
      fi
      TARGET="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "install.sh: unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ -z "${HOME:-}" ]]; then
  echo "install.sh: HOME is not set" >&2
  exit 1
fi

LEGACY="${HOME}/.agents/skills"
if [[ -z "$TARGET" ]]; then
  TARGET="$LEGACY"
fi

WORKDIR=""
cleanup() {
  if [[ -n "$WORKDIR" && -d "$WORKDIR" ]]; then
    rm -rf "$WORKDIR"
  fi
}
trap cleanup EXIT

local_repo_root() {
  local src="${BASH_SOURCE[0]:-}"
  if [[ -z "$src" || "$src" == "bash" || "$src" == "-" || ! -f "$src" ]]; then
    return 1
  fi
  local dir parent
  dir="$(cd "$(dirname "$src")" && pwd)"
  if [[ -d "$dir/skills" ]]; then
    printf '%s\n' "$dir"
    return 0
  fi
  parent="$(cd "$dir/.." && pwd)"
  if [[ -d "$parent/skills" ]]; then
    printf '%s\n' "$parent"
    return 0
  fi
  return 1
}

download_repo() {
  local work zip extract skills_dir
  work="$(mktemp -d)"
  WORKDIR="$work"
  zip="$work/repo.zip"
  extract="$work/extract"
  mkdir -p "$extract"
  echo "Downloading ${ZIP_URL}" >&2
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$ZIP_URL" -o "$zip"
  elif command -v wget >/dev/null 2>&1; then
    wget -q -O "$zip" "$ZIP_URL"
  else
    echo "install.sh: curl or wget is required to download the repository" >&2
    exit 1
  fi
  if command -v unzip >/dev/null 2>&1; then
    unzip -q "$zip" -d "$extract"
  elif command -v python3 >/dev/null 2>&1; then
    python3 -m zipfile -e "$zip" "$extract"
  else
    echo "install.sh: unzip or python3 is required to extract the repository" >&2
    exit 1
  fi
  # GitHub archive layout: <extract>/<repo>-<branch>/skills
  skills_dir="$(find "$extract" -mindepth 2 -maxdepth 2 -type d -name skills 2>/dev/null | head -n 1 || true)"
  if [[ -z "$skills_dir" ]]; then
    echo "install.sh: downloaded archive has no skills/ directory" >&2
    exit 1
  fi
  dirname "$skills_dir"
}

remove_old_skills() {
  local name dest
  [[ -d "$LEGACY" ]] || return 0
  for name in "${OLD_SKILLS[@]}"; do
    dest="${LEGACY}/${name}"
    if [[ -L "$dest" ]]; then
      rm -f "$dest"
      echo "Removed old separate skill: ${dest}"
    elif [[ -d "$dest" ]]; then
      rm -rf "$dest"
      echo "Removed old separate skill: ${dest}"
    fi
  done
}

install_from() {
  local repo_root="$1"
  local skills_dir="${repo_root}/skills"
  local src name dest found
  if [[ ! -d "$skills_dir" ]]; then
    echo "install.sh: skills/ not found in ${repo_root}" >&2
    exit 1
  fi
  found=0
  for src in "$skills_dir"/*; do
    [[ -d "$src" && -f "$src/SKILL.md" ]] || continue
    found=1
    break
  done
  if [[ "$found" -eq 0 ]]; then
    echo "install.sh: no skills with SKILL.md under ${skills_dir}" >&2
    exit 1
  fi

  remove_old_skills
  mkdir -p "$TARGET"
  for src in "$skills_dir"/*; do
    [[ -d "$src" && -f "$src/SKILL.md" ]] || continue
    name="$(basename "$src")"
    dest="${TARGET}/${name}"
    rm -rf "$dest"
    cp -R "$src" "$dest"
    echo "Installed ${name} -> ${dest}"
  done
  echo "Done. Open a new DSH / X6 Harness conversation and type /ui-design-workflow"
}

ROOT=""
if ROOT="$(local_repo_root)"; then
  install_from "$ROOT"
else
  ROOT="$(download_repo)"
  install_from "$ROOT"
fi
