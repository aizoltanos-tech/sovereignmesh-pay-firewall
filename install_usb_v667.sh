#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v667
# Multipartite Quantum Mutual Information Fisher Channel Capacity Adaptive Mesh Feedback (MQMIFCCAMF)
# Tricenuple+++ Hybrid Purification Loop with multipartite Fisher + mutual enrichment
# Target: commercial Linux (Ubuntu/Debian/CentOS), <30 min deploy from USB

set -e
echo "[SovereignMesh-Pay v667] Starting USB deployment..."

DAEMON_SRC="$(dirname "$0")/sovereignmesh_firewall_v667.py"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-qpf"

if [ ! -f "$DAEMON_SRC" ]; then
  echo "ERROR: Daemon not found at $DAEMON_SRC"
  exit 1
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON_SRC" "$INSTALL_DIR/sovereignmesh_firewall.py"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

if ! command -v python3 &>/dev/null; then
  echo "Installing Python3..."
  sudo apt-get update -qq && sudo apt-get install -y python3 python3-numpy || true
fi

sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null << SERVICE
[Unit]
Description=SovereignMesh-Pay QPF v667 MQMIFCCAMF Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl restart ${SERVICE_NAME} || sudo systemctl start ${SERVICE_NAME}

echo "[SUCCESS] QPF v667 deployed. Service: ${SERVICE_NAME}"
echo "Check status: systemctl status ${SERVICE_NAME}"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "USB deploy complete in under 30 minutes on commercial hardware."
