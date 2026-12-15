#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v751
# Multipartite Quantum Fisher Information Channel Capacity Mutual Adaptive Mesh Feedback (MQFICCMMAMF)
# with multipartite mutual information enrichment from quantum entanglement
# Installs on commercial Linux in <30 minutes
# Usage: sudo bash install_usb_v751.sh

set -e

VERSION="751"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall"

echo "=== SovereignMesh-Pay QPF v${VERSION} USB Installer ==="
echo "MQFICCMMAMF + multipartite mutual information enrichment from quantum entanglement + full QSIL stack"
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL)"

# Detect package manager
if command -v apt-get >/dev/null 2>&1; then
    PKG="apt-get"
    $PKG update -qq
    $PKG install -y python3 python3-pip python3-venv net-tools iproute2 >/dev/null
elif command -v dnf >/dev/null 2>&1; then
    PKG="dnf"
    $PKG install -y python3 python3-pip python3-venv iproute net-tools >/dev/null
elif command -v yum >/dev/null 2>&1; then
    PKG="yum"
    $PKG install -y python3 python3-pip iproute net-tools >/dev/null
else
    echo "Unsupported package manager. Install Python 3 manually."
    exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v${VERSION}.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

# Create systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v${VERSION}
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=on-failure
RestartSec=5
Environment=SOVEREIGNMESH_NODE_ID=BANK_NODE_001

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo ""
echo "=== Installation complete ==="
echo "Service: systemctl status ${SERVICE_NAME}"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "Daemon: ${INSTALL_DIR}/sovereignmesh_firewall.py"
echo "Ready for banking/payment infrastructure deployment."
echo "Official protocol: SovereignMesh_Pay_QPF_v751_Uredni_Protokol_QTP_QSIL.pdf"
