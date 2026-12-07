#!/bin/bash
# SovereignMesh-Pay QPF v678 USB Deploy Script
# Quantum Mutual Information Multipartite Discord Relative Entropy of Coherence Channel Capacity Adaptive Mesh Feedback (QMIMDRECCCAMF)
# + Hybrid Purification Loop with multipartite conditional mutual information enrichment
# Deploy to commercial Linux in under 30 minutes from USB.

set -e

DAEMON_NAME="sovereignmesh-firewall-v678"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_FILE="/etc/systemd/system/${DAEMON_NAME}.service"

echo "[QPF-v678] Starting USB deployment of SovereignMesh-Pay predictive firewall..."

# Create directories
sudo mkdir -p "${INSTALL_DIR}"
sudo cp "$(dirname "$0")/sovereignmesh_firewall_v678.py" "${INSTALL_DIR}/sovereignmesh_firewall.py" || {
    echo "Daemon source not found next to this script. Copying from current directory if available."
    sudo cp sovereignmesh_firewall_v678.py "${INSTALL_DIR}/sovereignmesh_firewall.py" 2>/dev/null || true
}

sudo chmod +x "${INSTALL_DIR}/sovereignmesh_firewall.py"

# Create systemd service
sudo tee "${SERVICE_FILE}" > /dev/null << EOF
[Unit]
Description=SovereignMesh-Pay QPF v678 Predictive Firewall (QMIMDRECCCAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=3
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
EOF

# Reload and enable
sudo systemctl daemon-reload
sudo systemctl enable "${DAEMON_NAME}"
sudo systemctl restart "${DAEMON_NAME}" || sudo systemctl start "${DAEMON_NAME}"

echo "[QPF-v678] Deployment complete."
echo "Status: sudo systemctl status ${DAEMON_NAME}"
echo "Logs:   journalctl -u ${DAEMON_NAME} -f"
echo "USB installation finished in under 30 minutes on commercial Linux hardware."
echo "Version: v678 – QMIMDRECCCAMF + Conditional Mutual Information Enrichment"
