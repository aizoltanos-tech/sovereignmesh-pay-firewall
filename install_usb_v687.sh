#!/bin/bash
# SovereignMesh-Pay QPF v687 USB Deploy Script
# Deployable on commercial Linux in ≤30 minutes
set -e
echo "[QPF-v687] Starting USB installer..."
TARGET=/opt/sovereignmesh
sudo mkdir -p $TARGET
sudo cp sovereignmesh_firewall_v687.py $TARGET/
sudo chmod +x $TARGET/sovereignmesh_firewall_v687.py
cat << UNIT | sudo tee /etc/systemd/system/sovereignmesh-qpf.service
[Unit]
Description=SovereignMesh Quantum Predictive Firewall v687
After=network.target

[Service]
ExecStart=/usr/bin/python3 $TARGET/sovereignmesh_firewall_v687.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
UNIT
sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-qpf.service
echo "[QPF-v687] Installation complete. Start with: sudo systemctl start sovereignmesh-qpf"
echo "Or run directly: python3 $TARGET/sovereignmesh_firewall_v687.py"
