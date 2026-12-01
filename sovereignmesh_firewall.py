#!/usr/bin/env python3
"""
SovereignMesh-Pay Predictive Security Firewall Daemon
Nativni prediktivni zabezpecovaci software pro bankovni infrastrukturu.

Funkce:
- Real-time Shannon entropy monitoring
- Deontic-style policy engine
- Nizka latence pomoci asyncio
- Integrace s Linux nftables
- QSIL-inspired logging
- USB deploy <30 min

Poznamka: Skutecna kvantova provazanost neumoznuje FTL prenos informace (No-Signaling Theorem).
"""

import asyncio
import json
import logging
import os
import sys
import time
from collections import Counter
from datetime import datetime
from typing import Dict, List

try:
    import numpy as np
except ImportError:
    os.system(f"{sys.executable} -m pip install numpy -q")
    import numpy as np

CONFIG = {
    "interface": "eth0",
    "entropy_threshold": 0.85,
    "block_on_anomaly": True,
    "log_file": "/var/log/sovereignmesh-firewall.log",
    "rules": [
        {"action": "ALLOW", "condition": "entropy < 0.7"},
        {"action": "DENY", "condition": "entropy > 0.9 OR fraud_risk > 80"},
        {"action": "MUST_VALIDATE", "condition": "tx_type == 'CLEARING_SETTLEMENT'"}
    ]
}

logging.basicConfig(level=logging.INFO, format='%(asctime)s [%(levelname)s] %(message)s')
logger = logging.getLogger("SovereignMesh")

class ShannonEntropyMonitor:
    @staticmethod
    def calculate(data: bytes) -> float:
        if not data: return 0.0
        counter = Counter(data)
        length = len(data)
        entropy = -sum((c/length)*np.log2(c/length) for c in counter.values())
        return min(1.0, entropy / 8.0)

class DeonticPolicyEngine:
    def __init__(self, rules):
        self.rules = rules
    def evaluate(self, context: Dict) -> str:
        for rule in self.rules:
            try:
                expr = rule["condition"]
                for k, v in context.items():
                    expr = expr.replace(k, repr(v) if isinstance(v, str) else str(v))
                if eval(expr, {"__builtins__": {}}, {}):
                    return rule["action"]
            except: pass
        return "ALLOW"

class SovereignMeshFirewall:
    def __init__(self):
        self.entropy_monitor = ShannonEntropyMonitor()
        self.policy = DeonticPolicyEngine(CONFIG["rules"])
        self.anomalies_detected = 0
        self.running = True
    async def process_packet(self, raw_data: bytes, metadata: Dict) -> bool:
        start = time.perf_counter()
        entropy = self.entropy_monitor.calculate(raw_data)
        context = {"entropy": entropy, "tx_type": metadata.get("tx_type", "unknown"), "fraud_risk": metadata.get("fraud_risk", 0)}
        action = self.policy.evaluate(context)
        latency_us = (time.perf_counter() - start) * 1_000_000
        log_entry = {"timestamp": datetime.utcnow().isoformat()+"Z", "entropy": round(entropy,4), "action": action, "latency_us": round(latency_us,2)}
        logger.info(json.dumps(log_entry, ensure_ascii=False))
        if action == "DENY" and CONFIG["block_on_anomaly"]:
            self.anomalies_detected += 1
            await self.block_source(metadata.get("src_ip", "unknown"))
            return False
        return True
    async def block_source(self, src_ip: str):
        if src_ip == "unknown": return
        cmd = f"nft add rule inet filter input ip saddr {src_ip} drop"
        proc = await asyncio.create_subprocess_shell(cmd)
        await proc.communicate()
        logger.warning(f"BLOCKED {src_ip}")
    async def simulate_traffic(self):
        logger.info("SovereignMesh Firewall spusten")
        while self.running:
            for payload, meta in [(b"PAYMENT:OK", {"tx_type":"INSTANT_PAYMENT", "fraud_risk":10}), (os.urandom(64), {"tx_type":"UNKNOWN", "fraud_risk":95})]:
                await self.process_packet(payload, meta)
                await asyncio.sleep(0.2)
    def stop(self):
        self.running = False

async def main():
    fw = SovereignMeshFirewall()
    try:
        await fw.simulate_traffic()
    except KeyboardInterrupt:
        fw.stop()

if __name__ == "__main__":
    print("=== SovereignMesh-Pay Predictive Firewall ===")
    asyncio.run(main())
