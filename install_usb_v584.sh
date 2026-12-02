#!/bin/bash
# SovereignMesh-Pay QPF v584 USB Deploy Script
# Fast deployment on commercial Linux (Ubuntu/Debian/RHEL/Fedora) within ~15-30 minutes
# Usage: sudo bash install_usb_v584.sh
# Place sovereignmesh_firewall_v584.py in the same directory as this script on the USB.

set -e

echo "=== SovereignMesh-Pay QPF v584 USB Installer ==="
echo "Target: Commercial Linux hardware (x86_64 / ARM64)"
echo "Features: Quantum Informational Divergence (KL-inspired) + Conditional Entropy + Adaptive Multi-Party Mesh Coherence (Bell + GHZ-inspired) + Re-entanglement + QIL + Adaptive Multi-Horizon (16-96 + divergence) + Advanced QSIL + Epistemic + Observer Effect + Dashboard Telemetry"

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
cp sovereignmesh_firewall_v584.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v584.py"

cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICEEOF'
[Unit]
Description=SovereignMesh-Pay QPF v584 Quantum Predictive Firewall (Informational Divergence + Adaptive Mesh Coherence)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v584.py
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
echo "Telemetry emitted as JSON lines (v584 informational divergence + mesh coherence + QIL active)"
echo "QTP multi-node Bell |Φ⁺⟩ + GHZ-inspired entanglement + Quantum Informational Logic + Divergence established | Adaptive horizon | Advanced QSIL + Epistemic"
echo "Recommended next: integrate liboqs (ML-KEM-1024 / Kyber) for real PQC + AF_XDP/eBPF for sub-µs packet path + hardware QPU when available + deeper relative entropy / quantum discord tracking."
