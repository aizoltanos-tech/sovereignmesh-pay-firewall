#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v671
set -e
VERSION="v671"
INSTALL_DIR="/opt/sovereignmesh-pay"
echo "Installing SovereignMesh-Pay ${VERSION}..."
mkdir -p ${INSTALL_DIR}
cp sovereignmesh_firewall_v671.py ${INSTALL_DIR}/
chmod +x ${INSTALL_DIR}/sovereignmesh_firewall_v671.py
echo "Done. Run: python3 ${INSTALL_DIR}/sovereignmesh_firewall_v671.py"
