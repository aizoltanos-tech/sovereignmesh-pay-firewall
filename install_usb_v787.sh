#!/bin/bash
# SovereignMesh-Pay QPF v787 USB Deployment Script
# Multipartite Quantum Conditional Mutual Information Relative Entropy of Coherence Mutual Information Coherent Holevo Capacity Fisher Adaptive Mesh Feedback (MQCMIMRECMIMCHCFAMF)
# + Duovicenuple Hybrid Purification Loop
# Deployable on commercial Linux hardware in under 30 minutes from USB

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v787 USB Installer"
echo "MQCMIMRECMIMCHCFAMF + Multipartite REC Enrichment"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"
DAEMON_FILE="sovereignmesh_firewall_v787.py"

# Detect USB mount or use current directory
if [ -f "./$DAEMON_FILE" ]; then
    SOURCE_DIR="."
elif [ -d "/media/usb" ]; then
    SOURCE_DIR="/media/usb"
else
    SOURCE_DIR="$(dirname "$0")"
fi

echo "[1/6] Creating installation directory..."
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$SOURCE_DIR/$DAEMON_FILE" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON_FILE"

echo "[2/6] Installing Python dependencies..."
sudo apt-get update -qq
sudo apt-get install -y python3 python3-pip >/dev/null 2>&1 || true

echo "[3/6] Creating systemd service..."
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null << SERVICE
[Unit]
Description=SovereignMesh-Pay QPF v787 Quantum Predictive Firewall
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON_FILE
Restart=always
RestartSec=3
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
SERVICE

echo "[4/6] Enabling and starting service..."
sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl restart ${SERVICE_NAME}

echo "[5/6] Verifying installation..."
sleep 2
if systemctl is-active --quiet ${SERVICE_NAME}; then
    echo "SUCCESS: QPF v787 is running"
    systemctl status ${SERVICE_NAME} --no-pager -l | head -20
else
    echo "WARNING: Service may need manual start. Check journalctl -u ${SERVICE_NAME}"
fi

echo "[6/6] Deployment complete."
echo "Official protocol: SovereignMesh_Pay_QPF_v787_Uredni_Protokol_QTP_QSIL.pdf"
echo "Daemon: $INSTALL_DIR/$DAEMON_FILE"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "=============================================="
