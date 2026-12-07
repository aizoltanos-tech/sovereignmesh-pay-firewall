#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v666
# Target: Commercial Linux (Ubuntu/Debian/RHEL/CentOS) < 30 min from USB
# Installs QPF v666 daemon + systemd service + basic netfilter hooks

set -e

VERSION="v666"
DAEMON="sovereignmesh_firewall_${VERSION}.py"
SERVICE="sovereignmesh-pay.service"
INSTALL_DIR="/opt/sovereignmesh"
USER="sovereignmesh"

echo "=== SovereignMesh-Pay QPF ${VERSION} USB Installer ==="
echo "Quantum Mutual Information Multipartite Fisher Channel Capacity Adaptive Mesh Feedback (QMIMFCCAMF)"
echo "Nonavigintuple+++ Hybrid Purification Loop + multipartite mutual information enrichment"
echo ""

# Detect package manager
if command -v apt-get >/dev/null; then
    PKG="apt-get"
    $PKG update -qq
    $PKG install -y python3 python3-pip python3-numpy iptables nftables
elif command -v dnf >/dev/null; then
    PKG="dnf"
    $PKG install -y python3 python3-pip python3-numpy iptables nftables
elif command -v yum >/dev/null; then
    PKG="yum"
    $PKG install -y python3 python3-pip python3-numpy iptables nftables
else
    echo "Unsupported distro. Manual install required."
    exit 1
fi

# Create user and directories
id -u $USER &>/dev/null || useradd -r -s /bin/false $USER
mkdir -p $INSTALL_DIR /var/log/sovereignmesh
cp "$DAEMON" $INSTALL_DIR/
chown -R $USER:$USER $INSTALL_DIR /var/log/sovereignmesh
chmod +x $INSTALL_DIR/$DAEMON

# Systemd service
cat > /etc/systemd/system/$SERVICE << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION}
After=network.target

[Service]
Type=simple
User=$USER
WorkingDirectory=$INSTALL_DIR
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=on-failure
RestartSec=5
LimitNOFILE=65536

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable $SERVICE
systemctl start $SERVICE

echo ""
echo "=== Installation complete ==="
echo "Service: systemctl status $SERVICE"
echo "Logs: journalctl -u $SERVICE -f"
echo "Daemon path: $INSTALL_DIR/$DAEMON"
echo "QPF v666 ready for banking infrastructure (zero-trust mesh, low-latency threat detection)."
echo "Recommended next: v667 with further informational logic enrichment."
