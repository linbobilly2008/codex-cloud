#!/usr/bin/env bash
set -euo pipefail

# Bootstrap cloud host for this project.
# Supports Debian/Ubuntu (apt) and RHEL/CentOS/Fedora (dnf/yum).

if [[ "$(id -u)" -eq 0 ]]; then
  TARGET_USER="${SUDO_USER:-root}"
else
  TARGET_USER="$(id -un)"
fi

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

install_with_apt() {
  sudo apt-get update
  sudo apt-get install -y ca-certificates curl gnupg lsb-release git tmux
  sudo install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  sudo chmod a+r /etc/apt/keyrings/docker.gpg
  echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
    https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
    sudo tee /etc/apt/sources.list.d/docker.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
}

install_with_dnf_or_yum() {
  PKG_MGR="dnf"
  if ! command_exists dnf; then
    PKG_MGR="yum"
  fi

  sudo "${PKG_MGR}" install -y yum-utils git tmux curl
  sudo "${PKG_MGR}" config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo || true
  sudo "${PKG_MGR}" install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
}

if command_exists apt-get; then
  install_with_apt
elif command_exists dnf || command_exists yum; then
  install_with_dnf_or_yum
else
  echo "[cloud-bootstrap] Unsupported Linux distro: apt/dnf/yum not found." >&2
  exit 1
fi

sudo systemctl enable --now docker
sudo usermod -aG docker "${TARGET_USER}" || true

echo "[cloud-bootstrap] Installed: docker, docker compose plugin, git, tmux"
echo "[cloud-bootstrap] User '${TARGET_USER}' added to docker group."
echo "[cloud-bootstrap] Re-login required for docker group to take effect."
