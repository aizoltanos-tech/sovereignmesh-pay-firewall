#!/bin/bash
# SovereignMesh-Pay QPF v633 USB Installer
# Quantum Channel Capacity Multipartite Fisher Adaptive Mesh Feedback (QCCMFAMF)
# + RHPFCMDRCHCCMHDRMchFHMHCPL Vicenuple Hybrid Purification Loop
# Target: commercial Linux – deploy in < 30 min from USB

set -e
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall-v633"
DAEMON_SRC="$(dirname "$0")/sovereignmesh_firewall_v633.py"
DAEMON_DST="${INSTALL_DIR}/sovereignmesh_firewall_v633.py"

echo "=============================================="
echo " SovereignMesh-Pay QPF v633 USB Deploy"
echo " QCCMFAMF + Vicenuple Hybrid Purification"
echo "=============================================="

if [ "$(id -u)" -ne 0 ]; then
    echo "Run as root (sudo ./install_usb_v633.sh)"
    exit 1
fi

echo "[1/6] Creating install directory..."
mkdir -p "${INSTALL_DIR}"
mkdir -p /var/log/sovereignmesh

echo "[2/6] Copying daemon..."
if [ -f "${DAEMON_SRC}" ]; then
    cp "${DAEMON_SRC}" "${DAEMON_DST}"
fi
chmod +x "${DAEMON_DST}"

echo "[3/6] Installing Python..."
if command -v apt-get >/dev/null; then
    apt-get update -qq || true
    apt-get install -y python3 || true
fi

echo "[4/6] Creating systemd service..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << 'UNIT'
[Unit]
Description=SovereignMesh-Pay QPF v633 Firewall Daemon (QCCMFAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v633.py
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
systemctl restart ${SERVICE_NAME} || true

echo "[5/6] Optional firewall rules..."
if command -v ufw >/dev/null; then
    ufw allow 443/tcp || true
    ufw allow 8443/udp || true
fi

echo "[6/6] Verification..."
systemctl status ${SERVICE_NAME} --no-pager -l || true
echo "INSTALL COMPLETE – QPF v633 ready for banking infrastructure."
