#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v ansible-playbook >/dev/null 2>&1; then
  echo "Installing Ansible..."
  sudo apt-get update
  sudo apt-get install -y ansible
fi

# Ensure community.general is available (in case ansible-core was installed instead of full ansible)
if ! ansible-galaxy collection list community.general >/dev/null 2>&1; then
  echo "Installing community.general collection..."
  ansible-galaxy collection install community.general
fi

echo "Running playbook..."
ansible-playbook \
  -i "${SCRIPT_DIR}/inventory.ini" \
  "${SCRIPT_DIR}/site.yml" \
  --ask-become-pass \
  "$@"
