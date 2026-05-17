#!/usr/bin/env bash
set -euo pipefail

# Simple data compliance checker
# Usage: .github/hooks/check_data_compliance.sh [file1 file2 ...]
# If no files provided, will check staged files (if in git) or common text files in repo.

patterns=(
  "api[_-]?key"
  "apikey"
  "access[_-]?token"
  "bearer "
  "client[_-]?secret"
  "private[_-]?key"
  "-----BEGIN (RSA )?PRIVATE KEY-----"
)

found=0
files_raw=""

if [ "$#" -gt 0 ]; then
  files_raw=$(printf "%s\n" "$@")
else
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    files_raw=$(git diff --cached --name-only --diff-filter=ACMRT || git ls-files)
  else
    files_raw=$(find . -type f \( -name "*.py" -o -name "*.js" -o -name "*.env" -o -name "*.sh" -o -name "*.yaml" -o -name "*.yml" -o -name "*.json" -o -name "*.md" -o -name "*.txt" -o -name "*.csv" -o -name "*.sql" \))
  fi
fi

# Helper to print matches via grep or perl
check_with_grep() {
  local f="$1"
  if grep -Eni --line-number -e "api[_-]?key" -e "apikey" -e "access[_-]?token" -e "bearer " -e "client[_-]?secret" -e "private[_-]?key" -e "-----BEGIN (RSA )?PRIVATE KEY-----" -- "$f" >/dev/null 2>&1; then
    echo "Potential secret found in $f:"
    grep -Eni --line-number -e "api[_-]?key" -e "apikey" -e "access[_-]?token" -e "bearer " -e "client[_-]?secret" -e "private[_-]?key" -e "-----BEGIN (RSA )?PRIVATE KEY-----" -- "$f" || true
    found=1
  fi
}

check_aws_key() {
  local f="$1"
  # Use perl for the AWS key regex (portable on macOS)
  if perl -ne 'print "$ARGV:$.:$&\n" if /AKIA[0-9A-Z]{16}/' -- "$f" 2>/dev/null | tee /dev/stderr | grep -q .; then
    found=1
  fi
}

while IFS= read -r f; do
  [ -n "$f" ] || continue
  [ -f "$f" ] || continue
  # skip large files (>1MB)
  size=0
  if stat -f%z "$f" >/dev/null 2>&1; then
    size=$(stat -f%z "$f" 2>/dev/null || echo 0)
  else
    size=$(stat -c%s "$f" 2>/dev/null || echo 0)
  fi
  if [ "$size" -gt 1048576 ]; then
    continue
  fi
  check_with_grep "$f"
  check_aws_key "$f"
done

if [ "$found" -ne 0 ]; then
  echo "DATA COMPLIANCE CHECK FAILED: potential secrets detected."
  exit 1
else
  echo "DATA COMPLIANCE CHECK PASSED."
  exit 0
fi
