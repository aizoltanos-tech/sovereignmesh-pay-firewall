#!/bin/bash
# SovereignMesh-Pay QPF v630 USB Deploy Script
# Quantum Channel Capacity Multipartite Discord Relative Entropy Adaptive Mesh Feedback (QCCMDREAMF)
# + RHPFCMDRCHCCMHDRMchPL Septendecuple Hybrid Purification Loop
# Target: commercial Linux (Ubuntu/Debian/RHEL/CentOS) < 30 min install

set -e

echo "=== SovereignMesh-Pay QPF v630 USB Installer ==="
echo "QCCMDREAMF + RHPFCMDRCHCCMHDRMchPL | Low-latency banking threat detection"

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v630.py"

# Detect package manager
if command -v apt-get >/dev/null; then
    PKG="apt-get"
    $PKG update -qq
    $PKG install -y python3 python3-pip python3-venv
elif command -v dnf >/dev/null; then
    PKG="dnf"
    $PKG install -y python3 python3-pip
elif command -v yum >/dev/null; then
    PKG="yum"
    $PKG install -y python3 python3-pip
else
    echo "Unsupported package manager. Install Python 3 manually."
    exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

# Optional venv
python3 -m venv "$INSTALL_DIR/venv" || true
"$INSTALL_DIR/venv/bin/pip" install --upgrade pip >/dev/null 2>&1 || true

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v630 (QCCMDREAMF + RHPFCMDRCHCCMHDRMchPL)
After=network.target

[Service]
Type=simple
WorkingDirectory=$INSTALL_DIR
ExecStart=$INSTALL_DIR/venv/bin/python $INSTALL_DIR/$DAEMON
Restart=on-failure
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "=== Installation complete ==="
echo "Service: systemctl status ${SERVICE_NAME}"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "Daemon path: $INSTALL_DIR/$DAEMON"
echo "QPF v630 ready for banking infrastructure deployment."
