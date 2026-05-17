#!/usr/bin/env bash
set -euo pipefail

# Install the data compliance check as a pre-commit hook in the current git repo.
# Usage: bash .github/hooks/install_hooks.sh

SCRIPT_REL_PATH=".github/hooks/check_data_compliance.sh"

if ! command -v git >/dev/null 2>&1; then
  echo "git not found; cannot install hook."
  exit 2
fi

# find git root
if ! GIT_ROOT=$(git rev-parse --show-toplevel 2>/dev/null); then
  echo "Not inside a git repository. To install manually, copy ${SCRIPT_REL_PATH} to your repo and create a .git/hooks/pre-commit file that calls it."
  exit 0
fi

HOOK_DIR="$GIT_ROOT/.git/hooks"
HOOK_FILE="$HOOK_DIR/pre-commit"

mkdir -p "$HOOK_DIR"

cat > "$HOOK_FILE" <<'HOOK'
#!/usr/bin/env bash
set -euo pipefail
# pre-commit hook to run project data compliance check
# Change directory to repo root
cd "$(git rev-parse --show-toplevel)"
# Execute the compliance script (relative path)
if [ -x "./.github/hooks/check_data_compliance.sh" ]; then
  ./.github/hooks/check_data_compliance.sh
else
  echo "Compliance script not found or not executable: ./.github/hooks/check_data_compliance.sh"
  exit 1
fi
HOOK

chmod +x "$HOOK_FILE" || true

# Ensure the compliance script itself is executable
if [ -f "$GIT_ROOT/$SCRIPT_REL_PATH" ]; then
  chmod +x "$GIT_ROOT/$SCRIPT_REL_PATH" || true
  echo "Installed pre-commit hook at $HOOK_FILE and made $SCRIPT_REL_PATH executable."
else
  echo "Warning: $SCRIPT_REL_PATH not found in repo root; created hook that will fail until the script is present."
fi

exit 0
