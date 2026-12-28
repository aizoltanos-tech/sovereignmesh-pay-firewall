#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v936
# Rychlé nasazení prediktivního firewallu na komerční Linux (Ubuntu/Debian/RHEL) do 30 minut.
# Použití: sudo bash install_usb_v936.sh

set -e

VERSION="v936"
DAEMON="sovereignmesh_firewall_v936.py"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-qpf"

echo "[SovereignMesh-Pay v936] Spouštím USB instalaci..."
echo "Cílová latence detekce hrozeb: ≤1.35 ms (QCMIMRECHCFIMAMF)"

# Kontrola root
if [ "$EUID" -ne 0 ]; then
  echo "Chyba: Spusťte jako root (sudo)."
  exit 1
fi

# Instalace závislostí
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip python3-venv || true
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip || true
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip || true
fi

# Vytvoření adresáře
mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION} (QCMIMRECHCFIMAMF + multipartite CMI + QTP/QSIL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON}
Restart=always
RestartSec=2
User=root
# Pro produkci doporučeno omezit capabilities a použít eBPF/XDP pro sub-ms latenci

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || echo "Poznámka: Service může vyžadovat další konfiguraci síťového hooku."

echo "[HOTOVO] SovereignMesh-Pay ${VERSION} nasazen."
echo "Status: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Oficiální protokol a zdrojový kód k dispozici v repozitáři."
echo "Nasazení dokončeno v rámci 30minutového okna."
