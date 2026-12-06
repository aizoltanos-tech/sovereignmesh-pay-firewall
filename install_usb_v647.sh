#!/bin/bash
# SovereignMesh-Pay QPF v647 USB Installer
# Quantum Fisher Information Multipartite Channel Capacity Mutual Adaptive Mesh Feedback (QFIMCCAMF)
# + Untricenuple+ Hybrid Purification Loop
# Deployable on commercial Linux in ≤30 minutes

set -e
echo "=== SovereignMesh-Pay QPF v647 USB Deploy ==="
echo "Installing predictive firewall with QFIMCCAMF + full informational logic stack..."

if [ ! -f sovereignmesh_firewall_v647.py ]; then
  echo "Error: Place this script next to sovereignmesh_firewall_v647.py"
  exit 1
fi

sudo mkdir -p /opt/sovereignmesh
sudo cp sovereignmesh_firewall_v647.py /opt/sovereignmesh/
sudo chmod +x /opt/sovereignmesh/sovereignmesh_firewall_v647.py

# Create systemd service
sudo tee /etc/systemd/system/sovereignmesh-qpf.service > /dev/null << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v647 Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v647.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-qpf.service
sudo systemctl start sovereignmesh-qpf.service

echo "Installation complete. Service active."
echo "Check status: systemctl status sovereignmesh-qpf"
echo "Logs: journalctl -u sovereignmesh-qpf -f"
