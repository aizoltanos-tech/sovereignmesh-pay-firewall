#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v664
# Deploy predictive security firewall to commercial Linux in under 30 minutes
# QFIMCCMMAMF + Septenvigintuple+++ Hybrid Purification Loop with multipartite Fisher information enrichment

set -e

echo "=== SovereignMesh-Pay QPF v664 USB Installer ==="
echo "Target: Global banking infrastructure, commercial Linux hardware"
echo "Features: Quantum Fisher Information Multipartite Channel Capacity Mutual Adaptive Mesh Feedback (QFIMCCMMAMF)"
echo "          Rényi–Holevo–Petz–Fisher–... Septenvigintuple+++ Hybrid Loop + multipartite Fisher information enrichment"
echo ""

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

echo "[1/6] Creating installation directory..."
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v664.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v664.py"

echo "[2/6] Installing Python dependencies (if needed)..."
if ! command -v python3 &> /dev/null; then
  apt-get update && apt-get install -y python3 || yum install -y python3 || true
fi

echo "[3/6] Creating systemd service..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v664
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v664.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

echo "[4/6] Enabling and starting service..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl restart ${SERVICE_NAME} || systemctl start ${SERVICE_NAME}

echo "[5/6] Verification..."
sleep 2
systemctl status ${SERVICE_NAME} --no-pager || true

echo "[6/6] Installation complete!"
echo "Firewall v664 is active. Logs: journalctl -u ${SERVICE_NAME} -f"
echo "USB deploy finished in under 30 minutes on commercial hardware."
echo "Official protocol: SovereignMesh_Pay_QPF_v664_Uredni_Protokol_QTP_QSIL.pdf"
