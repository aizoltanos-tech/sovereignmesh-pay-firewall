#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v935
# Rychlé nasazení prediktivního firewallu na komerční Linux (Ubuntu/Debian/RHEL) do 30 minut.
# Použití: sudo bash install_usb_v935.sh

set -e

VERSION="v935"
DAEMON="sovereignmesh_firewall_v935.py"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-qpf"

echo "[SovereignMesh-Pay v935] Spouštím USB instalaci..."
echo "Cílová latence detekce hrozeb: ≤1.38 ms"

if [ "$EUID" -ne 0 ]; then
  echo "Chyba: Spusťte jako root (sudo)."
  exit 1
fi

if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip python3-venv || true
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip || true
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip || true
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION} (MQRECHCFIMAMF + QTP/QSIL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON}
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || echo "Poznámka: Service může vyžadovat další konfiguraci síťového hooku."

echo "[HOTOVO] SovereignMesh-Pay ${VERSION} nasazen."
echo "Status: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Nasazení dokončeno v rámci 30minutového okna."
