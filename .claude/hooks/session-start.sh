#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "Installing Apache Ant..."

# Install Ant if not already present
if ! command -v ant &>/dev/null; then
  apt-get install -y -q ant
else
  echo "Apache Ant already installed: $(ant -version 2>&1 | head -1)"
fi

echo "Environment ready."
echo "  Java: $(java -version 2>&1 | head -1)"
echo "  Ant:  $(ant -version 2>&1 | head -1)"
