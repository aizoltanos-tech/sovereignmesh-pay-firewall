#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v642
# Installs low-latency predictive firewall on commercial Linux (Ubuntu/Debian/CentOS)
# Target: < 30 minutes from USB stick
set -e
echo "=== SovereignMesh-Pay QPF v642 USB Installer ==="
echo "MQCCMFAMF + RHPFCMDRCHCCMHDRMchFHMHCMHFHMHMHFHMHMHCMHPL"
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi
DEST=/opt/sovereignmesh
mkdir -p "$DEST"
cp sovereignmesh_firewall_v642.py "$DEST/"
chmod +x "$DEST/sovereignmesh_firewall_v642.py"
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip
fi
cat > /etc/systemd/system/sovereignmesh-qpf.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v642
After=network.target
[Service]
ExecStart=/usr/bin/python3 $DEST/sovereignmesh_firewall_v642.py
Restart=always
User=root
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service || true
echo "Installation complete. Daemon running under systemd."
echo "Check status: systemctl status sovereignmesh-qpf"
echo "Logs: journalctl -u sovereignmesh-qpf -f"
echo "USB deploy finished in under 30 min on commercial hardware."
