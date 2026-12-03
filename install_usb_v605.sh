#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v605
# QREDM-AF + RPHHP
set -e
VERSION="v605"
DAEMON_NAME="sovereignmesh-firewall"
DAEMON_PATH="/usr/local/bin/sovereignmesh_firewall_v605.py"
SERVICE_PATH="/etc/systemd/system/${DAEMON_NAME}.service"

echo "SovereignMesh-Pay Installer ${VERSION} (QREDM-AF + RPHHP)"
[ "$EUID" -ne 0 ] && { echo "Spuštěte jako root"; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "${SCRIPT_DIR}/sovereignmesh_firewall_v605.py" "$DAEMON_PATH"
chmod +x "$DAEMON_PATH"

cat > "$SERVICE_PATH" << EOF
[Unit]
Description=SovereignMesh-Pay Firewall ${VERSION}
After=network.target
[Service]
ExecStart=/usr/bin/python3 ${DAEMON_PATH}
Restart=on-failure
RestartSec=2
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable "${DAEMON_NAME}.service"
systemctl restart "${DAEMON_NAME}.service"
echo "v605 nasazeno. Logy: journalctl -u ${DAEMON_NAME} -f"
echo "Historicky nejnižší latence detekce aktivní s QREDM-AF."
