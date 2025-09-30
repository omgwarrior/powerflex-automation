#!/bin/bash
# Demo automation script for PowerFlex

echo "=== Demo: Create Volume with Python ==="
python3 python/deploy_volume.py --size-gb 10 --pool-id demo-pool --name demo-vol

echo "=== Demo: Create Snapshot ==="
python3 python/create_snapshot.py

echo "=== Demo: Collect Support Bundle ==="
python3 python/support_bundle.py

echo "=== Demo complete ==="
