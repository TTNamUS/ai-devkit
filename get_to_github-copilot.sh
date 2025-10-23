#!/usr/bin/env bash
set -euo pipefail

# ========= CONFIGURATION (customizable) =========
OWNER="TTNamUS"         
REPO="ai-devkit"             
REF="github-copilot"                  
ROOT="templates"

A_DIR="commands"                 
B_DIR="phases"                
ENV_DIR="env/claude"  

PROMPTS_DIR=".github/prompts"     
DOCS_DIR=".github/docs"           
ENV_TARGET_DIR=".github"            
ENV_SRC_FILE="CLAUDE.md"              
ENV_TARGET_FILE="copilot-instructions.md"    

PROMPTS_SUFFIX=".prompt.md"       
# MODE="ask"  # Configurable mode for chat

# ========= DOWNLOAD TAR.BALL ONCE =========
TMPDIR="$(mktemp -d)"
cleanup() { rm -rf "$TMPDIR"; }
trap cleanup EXIT

echo ">> Downloading tarball..."
# Tarball API (public or private + token if needed)
# export GITHUB_TOKEN="ghp_xxx"  # if private
AUTH=()
[[ -n "${GITHUB_TOKEN:-}" ]] && AUTH=(-H "Authorization: token $GITHUB_TOKEN")

curl -sSL "${AUTH[@]}" \
  "https://api.github.com/repos/${OWNER}/${REPO}/tarball/${REF}" \
  -o "${TMPDIR}/repo.tar.gz"

echo ">> Extracting..."
# Unzip and remove the root directory layer in the tarball (strip 1)
mkdir -p "${TMPDIR}/repo"
tar -xzf "${TMPDIR}/repo.tar.gz" -C "${TMPDIR}/repo"
# GitHub tarball creates a directory named like OWNER-REPO-SHA; find it:
ROOTDIR="$(find "${TMPDIR}/repo" -mindepth 1 -maxdepth 1 -type d | head -n1)"

# ========= PROCESS A: .md -> .prompt.md =========
echo ">> Processing A: ${ROOT}/${A_DIR} -> ${PROMPTS_DIR} (*.md -> *${PROMPTS_SUFFIX})"
find "${ROOTDIR}/${ROOT}/${A_DIR}" -type f -name '*.md' -print0 2>/dev/null | while IFS= read -r -d '' srcf; do
  rel="${srcf#${ROOTDIR}/${ROOT}/${A_DIR}/}"          
  base="${rel%.md}"                                   
  dst="${PROMPTS_DIR}/${base}${PROMPTS_SUFFIX}"       
  mkdir -p "$(dirname "$dst")"
  cp -f -- "$srcf" "$dst"
  # # Prepend header and copy content
  # { echo "---"; echo "mode: $MODE"; echo "---"; cat "$srcf"; } > "$dst"
  echo "A: $rel -> $dst"
done

# ========= PROCESS B: .md -> <name>/README.md =========
echo ">> Processing B: ${ROOT}/${B_DIR} -> ${DOCS_DIR}/<name>/README.md"
find "${ROOTDIR}/${ROOT}/${B_DIR}" -type f -name '*.md' -print0 2>/dev/null | while IFS= read -r -d '' srcf; do
  rel="${srcf#${ROOTDIR}/${ROOT}/${B_DIR}/}"          
  name_wo_ext="${rel%.md}"                            
  dst_dir="${DOCS_DIR}/${name_wo_ext}"
  dst="${dst_dir}/README.md"
  mkdir -p "$dst_dir"
  cp -f -- "$srcf" "$dst"
  echo "B: $rel -> $dst"
done

# ========= PROCESS ENV: main.md -> .github/copilot-instructions.md =========
echo ">> Processing ENV: ${ROOT}/${ENV_DIR}/${ENV_SRC_FILE} -> ${ENV_TARGET_DIR}/${ENV_TARGET_FILE}"
src_m="${ROOTDIR}/${ROOT}/${ENV_DIR}/${ENV_SRC_FILE}"
if [[ -f "$src_m" ]]; then
  mkdir -p "${ENV_TARGET_DIR}"
  cp -f -- "$src_m" "${ENV_TARGET_DIR}/${ENV_TARGET_FILE}"
  echo "ENV: $(basename "$src_m") -> ${ENV_TARGET_DIR}/${ENV_TARGET_FILE}"
else
  echo "WARN: Could not find ${ROOT}/${ENV_DIR}/${ENV_SRC_FILE} in repo."
fi

echo "Done."
