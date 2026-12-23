#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v867
# Nasazení prediktivního firewallu na komerční Linux hardware z USB do 30 minut
# Vyžaduje: root, Python 3.8+, základní síťové nástroje

set -e

VERSION="v867"
DAEMON="sovereignmesh_firewall_v867.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"

echo "[SovereignMesh-Pay] USB Installer ${VERSION}"
echo "Cílová latence detekce: < 2.3 µs (konceptuální na komerčním HW)"

if [ "$(id -u)" -ne 0 ]; then
  echo "Chyba: Spusťte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION}
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON}
Restart=on-failure
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "[OK] Firewall ${VERSION} nasazen a spuštěn."
echo "Kontrola stavu: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Nasazení dokončeno v rámci 30minutového okna."
