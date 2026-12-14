#!/bin/bash
# SovereignMesh-Pay QPF v743 USB Installer
# Multipartite Quantum Mutual Information Fisher Channel Capacity Adaptive Mesh Feedback (MQMIFCCAMF)
# + multipartite Fisher information enrichment from quantum entanglement + full QSIL
# Deployable on commercial Linux in <30 minutes from USB

set -e

VERSION="743"
DAEMON_NAME="sovereignmesh_firewall_v${VERSION}.py"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall"

echo "=== SovereignMesh-Pay QPF v${VERSION} USB Installer ==="
echo "MQMIFCCAMF + multipartite Fisher enrichment + QSIL"
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"

# Detect USB or current dir
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DAEMON_SRC="${SCRIPT_DIR}/${DAEMON_NAME}"

if [ ! -f "$DAEMON_SRC" ]; then
    echo "ERROR: Daemon file not found next to installer."
    exit 1
fi

# Install dependencies
if command -v apt-get >/dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
    sudo dnf install -y python3 python3-pip >/dev/null
elif command -v yum >/dev/null; then
    sudo yum install -y python3 python3-pip >/dev/null
else
    echo "WARNING: Unknown package manager. Ensure python3 is available."
fi

# Create install dir
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON_SRC" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON_NAME"

# Systemd service
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null << SERVICE
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v${VERSION}
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON_NAME}
Restart=always
RestartSec=2
Environment=SOVEREIGNMESH_NODE_ID=BANK_NODE_001

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl start ${SERVICE_NAME}

echo ""
echo "=== Installation complete ==="
echo "Daemon: ${INSTALL_DIR}/${DAEMON_NAME}"
echo "Service: systemctl status ${SERVICE_NAME}"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "USB deploy time: typically under 5-10 minutes on modern hardware."
echo "Official Czech protocol: SovereignMesh_Pay_QPF_v${VERSION}_Uredni_Protokol_QTP_QSIL.pdf"
echo "MQMIFCCAMF + full informational logic stack from quantum entanglement ACTIVE."
