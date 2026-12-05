#!/bin/bash
# SovereignMesh-Pay QPF v631 USB Installer
# Deployable on commercial Linux (Ubuntu/Debian/CentOS/RHEL) in ≤30 min from USB
# Includes QFIMCCAMF + Octodecuple Hybrid Purification Loop simulation

set -e

echo "=============================================="
echo " SovereignMesh-Pay QPF v631 USB Deploy"
echo " Quantum Fisher Information Multipartite Channel Capacity Adaptive Mesh Feedback"
echo " + RHPFCMDRCHCCMHDRMchFHPL Purification"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf-v631"
DAEMON_SRC="$(dirname "$0")/sovereignmesh_firewall_v631.py"

if [ ! -f "$DAEMON_SRC" ]; then
    echo "[ERROR] Daemon source not found next to this script. Copy both files to USB."
    exit 1
fi

echo "[1/6] Creating install directory..."
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON_SRC" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v631.py"

echo "[2/6] Installing Python dependencies (if needed)..."
if command -v apt-get >/dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y python3 python3-pip >/dev/null 2>&1 || true
elif command -v dnf >/dev/null; then
    sudo dnf install -y python3 python3-pip >/dev/null 2>&1 || true
elif command -v yum >/dev/null; then
    sudo yum install -y python3 python3-pip >/dev/null 2>&1 || true
fi

echo "[3/6] Creating systemd service..."
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay QPF v631 Predictive Firewall Daemon
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v631.py
Restart=on-failure
RestartSec=5
User=root
WorkingDirectory=${INSTALL_DIR}

[Install]
WantedBy=multi-user.target
EOF

echo "[4/6] Enabling and starting service..."
sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl start ${SERVICE_NAME}

echo "[5/6] Firewall rules (allow mesh traffic, optional)..."
if command -v ufw >/dev/null; then
    sudo ufw allow 443/tcp comment "SovereignMesh HTTPS" || true
    sudo ufw allow 8443/udp comment "QTTCP Mesh" || true
fi

echo "[6/6] Verification..."
sleep 2
sudo systemctl status ${SERVICE_NAME} --no-pager -l || true

echo ""
echo "=============================================="
echo " INSTALL COMPLETE – QPF v631"
echo " Daemon: $INSTALL_DIR/sovereignmesh_firewall_v631.py"
echo " Service: systemctl status ${SERVICE_NAME}"
echo " Logs: journalctl -u ${SERVICE_NAME} -f"
echo " Detection latency target: < 100 µs (simulated quantum-inspired)"
echo "=============================================="
echo "Ready for banking/payment infrastructure deployment."
