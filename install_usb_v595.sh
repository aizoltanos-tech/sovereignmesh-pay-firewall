#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v595
# Multipartite Discord Distribution Mesh (MDDM) + Tsallis Relative Entropy Coherence Adaptive Loop (TREC-AL)
# Quick install on commercial Linux (Ubuntu/Debian/CentOS/RHEL) in under 30 min from USB.

set -e

VERSION="v595"
DAEMON="sovereignmesh_firewall_v595.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

echo "=== SovereignMesh-Pay Firewall $VERSION USB Installer ==="
echo "MDDM + TREC-AL + full informational logic stack"

if [ "$(id -u)" -ne 0 ]; then
  echo "Error: Must run as root (sudo)."
  exit 1
fi

if command -v apt-get >/dev/null 2>&1; then
  apt-get update -qq
  apt-get install -y python3 python3-pip python3-venv
elif command -v dnf >/dev/null 2>&1; then
  dnf install -y python3 python3-pip
elif command -v yum >/dev/null 2>&1; then
  yum install -y python3 python3-pip
else
  echo "Unsupported package manager."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

python3 -m venv "$INSTALL_DIR/venv" || true
"$INSTALL_DIR/venv/bin/pip" install --upgrade pip >/dev/null 2>&1 || true

cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall $VERSION (MDDM + TREC-AL)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=$INSTALL_DIR/venv/bin/python $INSTALL_DIR/$DAEMON
Restart=on-failure
RestartSec=5
LimitNOFILE=65536

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}

echo "=== Installation complete ==="
echo "Daemon: $INSTALL_DIR/$DAEMON"
echo "Service: systemctl start $SERVICE_NAME"
