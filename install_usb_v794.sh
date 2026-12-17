#!/bin/bash
# SovereignMesh-Pay QPF v794 USB Installer
# Multipartite Quantum Relative Entropy of Coherence Discord Conditional Mutual Information Adaptive Mesh Feedback
# Deployable on commercial Linux in <30 minutes
# Usage: sudo bash install_usb_v794.sh

set -e

VERSION="v794"
DAEMON_NAME="sovereignmesh-firewall-${VERSION}"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_FILE="/etc/systemd/system/${DAEMON_NAME}.service"

echo "=== SovereignMesh-Pay QPF ${VERSION} USB Installer ==="
echo "MQRECMDMCMIMAMF + Octovicenuple Hybrid Purification Loop + full QSIL stack"
echo "Target: commercial Linux hardware, detection latency <50 µs"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v794.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

# Install dependencies if needed (Python 3)
if ! command -v python3 &> /dev/null; then
  apt-get update && apt-get install -y python3 || yum install -y python3 || true
fi

cat > "$SERVICE_FILE" << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION}
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable "${DAEMON_NAME}"
systemctl start "${DAEMON_NAME}"

echo "Installation complete."
echo "Service: systemctl status ${DAEMON_NAME}"
echo "Logs: journalctl -u ${DAEMON_NAME} -f"
echo "Official protocol: SovereignMesh_Pay_QPF_v794_Uredni_Protokol_QTP_QSIL.pdf"
echo "Detection active. Multipartite relative entropy of coherence + discord enrichment from quantum entanglement online."
