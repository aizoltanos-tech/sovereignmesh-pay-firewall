#!/bin/bash
# SovereignMesh-Pay QPF v745 USB Installer
# Multipartite Quantum Channel Capacity Mutual Fisher Adaptive Mesh Feedback (MQCCMFAMF)
# + multipartite mutual information enrichment from quantum entanglement
# Deployable on commercial Linux in <30 minutes

set -e

VERSION="745"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

echo "=== SovereignMesh-Pay Firewall v${VERSION} USB Deploy ==="
echo "MQCCMFAMF + multipartite mutual information enrichment"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DAEMON_SRC="${SCRIPT_DIR}/sovereignmesh_firewall_v${VERSION}.py"

if [ ! -f "$DAEMON_SRC" ]; then
    echo "ERROR: Daemon not found at $DAEMON_SRC"
    exit 1
fi

if command -v apt-get >/dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
    sudo dnf install -y python3 >/dev/null
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON_SRC" "$INSTALL_DIR/sovereignmesh_firewall.py"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null << SERVICE
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v${VERSION} (MQCCMFAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root
Environment=SOVEREIGNMESH_NODE_ID=BANK_NODE_001

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl restart ${SERVICE_NAME}

echo "=== Installation complete ==="
echo "Service: systemctl status ${SERVICE_NAME}"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "Status: Ready for banking infrastructure deployment"
