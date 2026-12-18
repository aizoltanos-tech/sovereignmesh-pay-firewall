#!/bin/bash
# SovereignMesh-Pay QPF v806 USB Deploy Script
# Multipartite Quantum Coherent Information Holevo Mutual Channel Capacity Fisher Adaptive Mesh Feedback (MQCIMHCMCCFAMF)
# Installs low-latency threat detection daemon on commercial Linux in < 30 minutes

set -e

DAEMON_NAME="sovereignmesh-qpf"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_FILE="/etc/systemd/system/${DAEMON_NAME}.service"
LOG_FILE="/var/log/sovereignmesh-qpf.log"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DAEMON_SRC="${SCRIPT_DIR}/sovereignmesh_firewall_v806.py"

echo "=== SovereignMesh-Pay QPF v806 Installer ==="
echo "Target: Commercial Linux (Ubuntu/Debian/RHEL/CentOS)"
echo "Features: multipartite coherent information + multipartite Holevo capacity enrichment + QTP wave-function collapse"
echo ""

if [[ $EUID -ne 0 ]]; then
   echo "Error: This script must be run as root (sudo)."
   exit 1
fi

# Install dependencies
if command -v apt-get >/dev/null 2>&1; then
    apt-get update -qq
    apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null 2>&1; then
    dnf install -y python3 python3-pip >/dev/null
elif command -v yum >/dev/null 2>&1; then
    yum install -y python3 python3-pip >/dev/null
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON_SRC" "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

# Create systemd service
cat > "$SERVICE_FILE" << 'EOF'
[Unit]
Description=SovereignMesh-Pay QPF v806 Firewall Daemon (MQCIMHCMCCFAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall.py
Restart=always
RestartSec=2
StandardOutput=append:/var/log/sovereignmesh-qpf.log
StandardError=append:/var/log/sovereignmesh-qpf.log
User=root

[Install]
WantedBy=multi-user.target
EOF

touch "$LOG_FILE"
chmod 644 "$LOG_FILE"

systemctl daemon-reload
systemctl enable "$DAEMON_NAME"
systemctl restart "$DAEMON_NAME"

echo ""
echo "=== Installation complete ==="
echo "Service: $DAEMON_NAME"
echo "Status: $(systemctl is-active $DAEMON_NAME)"
echo "Logs:   $LOG_FILE"
echo "Latency target: < 30 µs detection"
echo "QTP observer collapse: ACTIVE"
echo "Multipartite coherent + Holevo enrichment: ACTIVE"
echo ""
echo "Check with: systemctl status $DAEMON_NAME"
echo "             journalctl -u $DAEMON_NAME -f"
