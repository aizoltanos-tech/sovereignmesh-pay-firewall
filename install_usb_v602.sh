#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v602
# Quantum Fisher Information Mesh Feedback (QFIMF) + Rényi Relative Entropy Adaptive Purification (RREAP)
# Target: deploy in ≤ 30 minutes on commercial Linux (Ubuntu/Debian/CentOS/RHEL/Fedora)
# Usage: sudo bash install_usb_v602.sh

set -e

VERSION="v602"
DAEMON_NAME="sovereignmesh-firewall"
DAEMON_PATH="/usr/local/bin/sovereignmesh_firewall_v602.py"
SERVICE_PATH="/etc/systemd/system/${DAEMON_NAME}.service"
LOG_DIR="/var/log"

echo "=============================================="
echo " SovereignMesh-Pay Firewall Installer ${VERSION}"
echo " QFIMF + RREAP + full informational logic stack"
echo "=============================================="

if [ "$EUID" -ne 0 ]; then
  echo "Error: must run as root (sudo)"
  exit 1
fi

# Detect distro
if [ -f /etc/os-release ]; then
  . /etc/os-release
  echo "Detected OS: $NAME $VERSION_ID"
else
  echo "Warning: unknown OS, proceeding with generic install"
fi

# Install dependencies (minimal)
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip >/dev/null || true
elif command -v dnf >/dev/null; then
  dnf install -y python3 >/dev/null || true
elif command -v yum >/dev/null; then
  yum install -y python3 >/dev/null || true
fi

# Copy daemon
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "${SCRIPT_DIR}/sovereignmesh_firewall_v602.py" ]; then
  cp "${SCRIPT_DIR}/sovereignmesh_firewall_v602.py" "$DAEMON_PATH"
else
  echo "Error: sovereignmesh_firewall_v602.py not found in script directory"
  exit 1
fi
chmod +x "$DAEMON_PATH"
echo "Daemon installed to $DAEMON_PATH"

# Create systemd service
cat > "$SERVICE_PATH" << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION} (QFIMF + RREAP)
After=network.target
Wants=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${DAEMON_PATH}
Restart=on-failure
RestartSec=2
User=root
StandardOutput=append:${LOG_DIR}/sovereignmesh-firewall.log
StandardError=append:${LOG_DIR}/sovereignmesh-firewall.log
LimitNOFILE=65536

[Install]
WantedBy=multi-user.target
EOF

# Enable and start
systemctl daemon-reload
systemctl enable "${DAEMON_NAME}.service"
systemctl restart "${DAEMON_NAME}.service" || systemctl start "${DAEMON_NAME}.service"

echo ""
echo "Installation complete."
echo "Status: systemctl status ${DAEMON_NAME}"
echo "Logs:   journalctl -u ${DAEMON_NAME} -f"
echo "Or:     tail -f ${LOG_DIR}/sovereignmesh-firewall.log"
echo ""
echo "Target detection latency: low μs range on commercial hardware."
echo "Official Czech protocol: SovereignMesh_Pay_QPF_v602_Uredni_Protokol_QTP_QSIL.pdf"
echo "=============================================="
