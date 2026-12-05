#!/bin/bash
# SovereignMesh-Pay QPF v624 USB Installer
# Quantum Holevo Capacity Multipartite Conditional Adaptive Mesh Feedback (QHCMCAMF)
# + RHPFCMDRCHCHPL Undecuple Hybrid Purification Loop
# Deployable on commercial Linux in < 30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v624 USB Deployment ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"
echo "Features: QHCMCAMF + RHPFCMDRCHCHPL + full informational logic stack"

DAEMON_SRC="$(dirname "$0")/sovereignmesh_firewall_v624.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf-v624"

if [ ! -f "$DAEMON_SRC" ]; then
    echo "ERROR: Daemon source not found next to this script. Place sovereignmesh_firewall_v624.py in the same directory."
    exit 1
fi

echo "[1/6] Creating installation directory..."
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON_SRC" "$INSTALL_DIR/sovereignmesh_firewall_v624.py"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v624.py"

echo "[2/6] Ensuring Python 3 and dependencies..."
if ! command -v python3 &> /dev/null; then
    echo "Python 3 not found. Attempting install..."
    if command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y python3
    elif command -v yum &> /dev/null; then
        sudo yum install -y python3
    else
        echo "Please install Python 3 manually."
        exit 1
    fi
fi

echo "[3/6] Creating systemd service..."
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v624
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v624.py
Restart=on-failure
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

echo "[4/6] Reloading systemd and enabling service..."
sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}.service

echo "[5/6] Starting daemon..."
sudo systemctl start ${SERVICE_NAME}.service

echo "[6/6] Verification..."
sleep 2
if systemctl is-active --quiet ${SERVICE_NAME}; then
    echo "SUCCESS: QPF v624 is running."
    echo "Logs: journalctl -u ${SERVICE_NAME} -f"
    echo "Status: systemctl status ${SERVICE_NAME}"
else
    echo "WARNING: Service may need manual start. Check logs."
fi

echo ""
echo "=== Deployment complete ==="
echo "Official protocol: SovereignMesh_Pay_QPF_v624_Uredni_Protokol_QTP_QSIL.pdf"
echo "Node ready for banking/payment infrastructure integration."
