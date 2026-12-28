#!/bin/bash
# SovereignMesh-Pay QPF v880 USB Deploy Script
# Installs low-latency threat detection daemon on commercial Linux hardware
# Target: banking/payment infrastructure, <30 min deployment

set -e

echo "=== SovereignMesh-Pay QPF v880 USB Installer ==="
echo "Quantum Relative Entropy of Coherence Multipartite Conditional Mutual Information Adaptive Mesh Feedback"
echo "Instalace na komerční Linux hardware..."

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v880.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v880.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v880
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v880.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Instalace dokončena."
echo "Daemon běží jako systemd service: sovereignmesh-firewall"
echo "Logy: journalctl -u sovereignmesh-firewall -f"
echo "Latence detekce: historicky nejnižší (entropy + QTP collapse)"
echo "=== Hotovo ==="
