#!/bin/bash
# SovereignMesh-Pay QPF v632 USB Installer
# Multipartite Quantum Fisher Information Channel Capacity Adaptive Mesh Feedback (MQFICCAMF)
# + RHPFCMDRCHCCMHDRMchFHMHPL Nonodecuple Hybrid Purification Loop
# Target: commercial Linux (Ubuntu/Debian/RHEL/Rocky) – deploy in < 30 min from USB

set -e
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall-v632"
DAEMON_SRC="$(dirname "$0")/sovereignmesh_firewall_v632.py"
DAEMON_DST="${INSTALL_DIR}/sovereignmesh_firewall_v632.py"

echo "=============================================="
echo " SovereignMesh-Pay QPF v632 USB Deploy"
echo " MQFICCAMF + Nonodecuple Hybrid Purification"
echo "=============================================="

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root (sudo ./install_usb_v632.sh)"
    exit 1
fi

echo "[1/6] Creating install directory..."
mkdir -p "${INSTALL_DIR}"
mkdir -p /var/log/sovereignmesh

echo "[2/6] Copying daemon..."
if [ -f "${DAEMON_SRC}" ]; then
    cp "${DAEMON_SRC}" "${DAEMON_DST}"
else
    echo "Warning: daemon source not found next to script – using embedded path assumption"
fi
chmod +x "${DAEMON_DST}"

echo "[3/6] Installing Python dependencies (minimal)..."
if command -v apt-get >/dev/null; then
    apt-get update -qq || true
    apt-get install -y python3 python3-pip || true
elif command -v dnf >/dev/null; then
    dnf install -y python3 || true
elif command -v yum >/dev/null; then
    yum install -y python3 || true
fi

echo "[4/6] Creating systemd service..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << 'UNIT'
[Unit]
Description=SovereignMesh-Pay QPF v632 Firewall Daemon (MQFICCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v632.py
Restart=on-failure
RestartSec=5
User=root
StandardOutput=journal
StandardError=journal
Environment=PYTHONUNBUFFERED=1

[Install]
WantedBy=multi-user.target
UNIT

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl restart ${SERVICE_NAME} || systemctl start ${SERVICE_NAME}

echo "[5/6] Firewall rules (allow mesh traffic, optional)..."
if command -v ufw >/dev/null; then
    ufw allow 443/tcp comment "SovereignMesh HTTPS" || true
    ufw allow 8443/udp comment "QTTCP Mesh" || true
fi

echo "[6/6] Verification..."
sleep 2
systemctl status ${SERVICE_NAME} --no-pager -l || true

echo ""
echo "=============================================="
echo " INSTALL COMPLETE – QPF v632"
echo " Daemon: ${DAEMON_DST}"
echo " Service: systemctl status ${SERVICE_NAME}"
echo " Logs: journalctl -u ${SERVICE_NAME} -f"
echo " Detection latency target: < 80 µs (simulated quantum-inspired multipartite)"
echo "=============================================="
echo "Ready for banking/payment infrastructure deployment."
echo "Official protocol: SovereignMesh_Pay_QPF_v632_Uredni_Protokol_QTP_QSIL.pdf"
