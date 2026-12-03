#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v603
# QCCMAF + HRHPL
set -e
VERSION="v603"
DAEMON_NAME="sovereignmesh-firewall"
DAEMON_PATH="/usr/local/bin/sovereignmesh_firewall_v603.py"
SERVICE_PATH="/etc/systemd/system/${DAEMON_NAME}.service"

echo "SovereignMesh-Pay Installer ${VERSION} (QCCMAF + HRHPL)"
[ "$EUID" -ne 0 ] && { echo "Run as root"; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "${SCRIPT_DIR}/sovereignmesh_firewall_v603.py" "$DAEMON_PATH"
chmod +x "$DAEMON_PATH"

cat > "$SERVICE_PATH" << EOF
[Unit]
Description=SovereignMesh-Pay Firewall ${VERSION}
After=network.target
[Service]
ExecStart=/usr/bin/python3 ${DAEMON_PATH}
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable "${DAEMON_NAME}.service"
systemctl restart "${DAEMON_NAME}.service"
echo "v603 deployed. Logs: journalctl -u ${DAEMON_NAME} -f"
