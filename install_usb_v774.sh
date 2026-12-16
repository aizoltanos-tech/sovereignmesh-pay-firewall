#!/bin/bash
# SovereignMesh-Pay QPF v774 USB Deploy Script
# Quantum Mutual Information Multipartite Holevo Capacity Tsallis Adaptive Mesh Feedback (QMIMHCTAMF)
# + Octuple Hybrid Purification Loop with multipartite discord enrichment
# Fast deployment to commercial Linux hardware for banking infrastructure

set -e

VERSION="v774"
DAEMON="sovereignmesh_firewall_v774.py"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall"

echo "=== SovereignMesh-Pay QPF ${VERSION} USB Installer ==="
echo "Target: Commercial Linux (Ubuntu/Debian/RHEL/CentOS)"
echo "Features: QMIMHCTAMF + Rényi–Tsallis–Fisher–CMI–Holevo–Coherent–Mutual–Discord Octuple Hybrid + multipartite discord + QSIL"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

# Install dependencies
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip python3-venv
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip
fi

# Create install directory
mkdir -p ${INSTALL_DIR}
cp "$(dirname "$0")/${DAEMON}" ${INSTALL_DIR}/ || cp ${DAEMON} ${INSTALL_DIR}/
chmod +x ${INSTALL_DIR}/${DAEMON}

# Create systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION}
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON}
Restart=always
RestartSec=2
# Low latency: high priority
Nice=-10
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=50

[Install]
WantedBy=multi-user.target
EOF

# Enable and start
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "=== Installation complete ==="
echo "Service: systemctl status ${SERVICE_NAME}"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "Daemon: ${INSTALL_DIR}/${DAEMON}"
echo "Ready for banking infrastructure deployment. Latency target: <1ms detection."
echo "Official protocol: SovereignMesh_Pay_QPF_v774_Uredni_Protokol_QTP_QSIL.pdf"
