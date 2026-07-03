#!/usr/bin/env bash
# generate-ssh-key.sh
# Generates SSH keys with consistent naming
#
# Convention: YYYYMMDD-<organization>-<purpose>_id_ed25519
#
# Scope = organization or platform for which the key is intended
#   e.g. msp, hetzner, homelab, github, gitlab, company name, customer name, personal
#
# Purpose = what the key is used for within that organization
#   e.g. ansible, deploy, bootstrap, git, ci, management

set -euo pipefail

NAME=rob
SSH_DIR="${HOME}/.ssh"
KEY_TYPE=ed25519
DATE=$(date +%Y%m%d)

echo ""
echo "SSH Key Generator"
echo "─────────────────────"
echo ""

# Scope - organization or platform
echo -n "Scope (e.g. msp, homelab, customer): "
read -r SCOPE

# Purpose - function within the organization
echo "Enter purpose (e.g. ansible, ci, git, admin): "
read -r PURPOSE

# Normalize to lowercase with hyphens
NAME=$(echo "${NAME}"       | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9-]/-/g')
SCOPE=$(echo "${SCOPE}"     | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9-]/-/g')
PURPOSE=$(echo "${PURPOSE}" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9-]/-/g')

FILENAME="${DATE}-${SCOPE}-${PURPOSE}_id_${KEY_TYPE}"
KEY_PATH="${SSH_DIR}/${FILENAME}"
COMMENT="${NAME}-${SCOPE}-${PURPOSE}"

echo ""
echo "Key is being generated: ${KEY_PATH}"
echo "Comment:                ${COMMENT}"
echo ""

mkdir -p "${SSH_DIR}"
chmod 700 "${SSH_DIR}"

ssh-keygen -t ${KEY_TYPE} \
    -C "${COMMENT}" \
    -f "${KEY_PATH}"

chmod 600 "${KEY_PATH}"
chmod 644 "${KEY_PATH}.pub"

echo ""
echo "Public key:"
echo ""
cat "${KEY_PATH}.pub"
echo ""
echo "Fingerprint:"
ssh-keygen -lf "${KEY_PATH}.pub"
echo ""
