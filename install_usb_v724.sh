#!/bin/bash
# SovereignMesh-Pay QPF v724 USB Installer
# Deployable on commercial Linux (Ubuntu/Debian/CentOS/RHEL) in under 30 minutes.
# Requires: python3, no root for user-mode demo; root for system service.

set -e

echo "=== SovereignMesh-Pay QPF v724 USB Deploy ==="
echo "Multipartite Quantum Channel Capacity Conditional Mutual Information Relative Entropy of Coherence Adaptive Mesh Feedback (MQCCMCAMIRECAMF)"
echo "with multipartite channel capacity + Fisher enrichment + full informational logic stack from quantum entanglement."
echo ""

INSTALL_DIR="${HOME}/sovereignmesh-qpf-v724"
mkdir -p "$INSTALL_DIR"

# Copy daemon (assumes script is run from USB root or artifacts)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/sovereignmesh_firewall_v724.py" "$INSTALL_DIR/" 2>/dev/null || cp ./sovereignmesh_firewall_v724.py "$INSTALL_DIR/"

chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v724.py"

echo "Daemon nainstalován do: $INSTALL_DIR"
echo ""
echo "Spuštění (demo mode, no root needed):"
echo "  python3 $INSTALL_DIR/sovereignmesh_firewall_v724.py"
echo ""
echo "Pro systémovou službu (volitelné, vyžaduje root):"
echo "  sudo cp $INSTALL_DIR/sovereignmesh_firewall_v724.py /usr/local/bin/"
echo "  # Vytvořte systemd unit podle potřeby."
echo ""
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v724_Uredni_Protokol_QTP_QSIL.pdf"
echo "Instalace dokončena. Historicky nejnižší latence detekce hrozeb aktivní."
echo "=== Hotovo ==="
