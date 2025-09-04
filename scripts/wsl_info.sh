#!/usr/bin/env bash
set -e
echo "[WSL INFO]"
echo "User: $(whoami)"
echo "Kernel: $(uname -a)"
echo "WSL Distro: $WSL_DISTRO_NAME"
echo "Shell: $SHELL"
echo "Git: $(git --version 2>/dev/null || echo 'git not found')"
echo "Python: $(python3 --version 2>/dev/null || echo 'python3 not found')"
echo "Pip: $(pip3 --version 2>/dev/null || echo 'pip3 not found')"
echo "SSH: $(ssh -V 2>&1 | head -1)"
