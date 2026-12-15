#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v754
# Quantum Fisher Information Multipartite Mutual Channel Capacity Adaptive Mesh Feedback (QFIMMCCAMF)
# + multipartite Fisher + mutual + coherent information enrichment from quantum entanglement
# Full QSIL informational logic stack
# Target: commercial Linux (Ubuntu/Debian/RHEL/CentOS) – install < 30 min from USB

set -e

VERSION="v754"
DAEMON="sovereignmesh_firewall_v754.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
LOG_FILE="/var/log/sovereignmesh-pay.log"

echo "=== SovereignMesh-Pay QPF $VERSION USB Installer ==="
echo "QFIMMCCAMF + Multipartite Fisher + Mutual + Coherent Enrichment + QSIL"
echo "Starting deployment on commercial Linux hardware..."

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo ./install_usb_v754.sh)"
  exit 1
fi

# Dependencies
echo "[1/6] Installing dependencies (python3, numpy)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq && apt-get install -y python3 python3-numpy python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-numpy >/dev/null
elif command -v yum >/dev/null; then
  yum install -y python3 python3-numpy >/dev/null
else
  echo "Unsupported package manager. Install python3 + numpy manually."
fi

# Install directory
echo "[2/6] Creating install directory..."
mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
echo "[3/6] Configuring systemd service for low-latency continuous monitoring..."
cat > /etc/systemd/system/sovereignmesh-pay.service << SERVICEEOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall $VERSION (QFIMMCCAMF + Fisher/Mutual/Coherent Enrichment)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=always
RestartSec=2
User=root
StandardOutput=append:$LOG_FILE
StandardError=append:$LOG_FILE
Nice=-10

[Install]
WantedBy=multi-user.target
SERVICEEOF

systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service || true

# Log rotation
echo "[4/6] Setting up log rotation..."
cat > /etc/logrotate.d/sovereignmesh-pay << LOGEOF
$LOG_FILE {
    daily
    rotate 7
    compress
    missingok
    notifempty
}
LOGEOF

# Verification
echo "[5/6] Verification..."
sleep 2
if systemctl is-active --quiet sovereignmesh-pay.service; then
  echo "Service ACTIVE. Detection latency target < 5 ms @ ~20 Hz."
else
  echo "Service start pending. Check journalctl -u sovereignmesh-pay"
fi

echo "[6/6] Deployment complete."
echo "Official Czech protocol: SovereignMesh_Pay_QPF_v754_Uredni_Protokol_QTP_QSIL.pdf"
echo "Logs: journalctl -u sovereignmesh-pay -f"
echo "Status: systemctl status sovereignmesh-pay"
echo "=== USB install finished in < 30 min on commercial Linux ==="
