#!/bin/bash
# SovereignMesh-Pay QPF v699 USB Deploy Script
# Installs low-latency predictive firewall daemon on commercial Linux in <30 minutes.
# Requires: Python 3.8+, root or sudo for systemd (optional).

set -e

echo "=== SovereignMesh-Pay QPF v699 USB Installer ==="
echo "Quantum Discord Conditional Relative Entropy Multipartite Adaptive Mesh Feedback (QDCREMAMF)"
echo "Deploying to commercial Linux hardware..."

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"

# Copy daemon (assumes script is run from USB root containing the .py)
cp sovereignmesh_firewall_v699.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v699.py"

# Optional: create systemd service
if command -v systemctl >/dev/null; then
    cat > /etc/systemd/system/sovereignmesh-qpf.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v699 Predictive Firewall
After=network.target

[Service]
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v699.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF
    systemctl daemon-reload
    systemctl enable sovereignmesh-qpf.service
    echo "Systemd service enabled."
fi

echo "Installation complete."
echo "Run manually: python3 $INSTALL_DIR/sovereignmesh_firewall_v699.py"
echo "Or: systemctl start sovereignmesh-qpf"
echo "Official protocol: SovereignMesh_Pay_QPF_v699_Uredni_Protokol_QTP_QSIL.pdf"
echo "Ready for global banking infrastructure."
