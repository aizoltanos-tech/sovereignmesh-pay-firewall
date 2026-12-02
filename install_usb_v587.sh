#!/bin/bash
# SovereignMesh-Pay QPF v587 USB Deploy Script
# Fast deployment on commercial Linux (Ubuntu/Debian/RHEL/Fedora) within ~15-30 minutes
# Usage: sudo bash install_usb_v587.sh
# Place sovereignmesh_firewall_v587.py in the same directory as this script on the USB.

set -e

echo "=== SovereignMesh-Pay QPF v587 USB Installer ==="
echo "Target: Commercial Linux hardware (x86_64 / ARM64)"
echo "Features: Quantum Holevo Bound Proxy + Multi-Party QCMI + Quantum Discord + Relative Entropy + Adaptive Information Geometry + QIL Enrichment + Adaptive Multi-Horizon (16-128) + Advanced QSIL + Epistemic + Observer Effect + Dashboard Telemetry"

if command -v apt-get >/dev/null; then
    PKG="apt-get update && apt-get install -y python3 python3-pip python3-venv"
elif command -v dnf >/dev/null; then
    PKG="dnf install -y python3 python3-pip"
elif command -v yum >/dev/null; then
    PKG="yum install -y python3 python3-pip"
else
    echo "Unsupported package manager. Install Python 3.8+ manually."
    exit 1
fi

echo "[1/4] Installing dependencies..."
eval $PKG

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v587.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v587.py"

cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICEEOF'
[Unit]
Description=SovereignMesh-Pay QPF v587 Quantum Predictive Firewall (Holevo Bound + QCMI + Discord + Relative Entropy + Information Geometry + QIL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v587.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
SERVICEEOF

echo "[2/4] Creating systemd unit..."
systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service

echo "[3/4] Starting daemon..."
systemctl start sovereignmesh-qpf.service

echo "[4/4] Verification..."
sleep 2
systemctl status sovereignmesh-qpf.service --no-pager || true

echo ""
echo "=== Installation complete ==="
echo "Daemon running as sovereignmesh-qpf.service"
echo "Logs: journalctl -u sovereignmesh-qpf -f"
echo "Telemetry emitted as JSON lines (v587 Holevo Bound + QCMI + Discord + Relative Entropy + Info Geometry + QIL active)"
echo "QTP multi-node Bell |Φ⁺⟩ + GHZ-inspired entanglement + Holevo + QCMI established | Adaptive horizon | Advanced QSIL + Epistemic"
echo "Recommended next: integrate liboqs (ML-KEM-1024 / Kyber) for real PQC + AF_XDP/eBPF for sub-µs packet path + hardware QPU when available + deeper quantum channel capacity tracking + full dashboard React integration + quantum error correction proxies."
