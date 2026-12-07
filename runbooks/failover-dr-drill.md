# Multi-Region Failover & DR Drill Runbook

## Pre-Flight Checks
1. Verify Azure Site Recovery replication health is `Protected` (RPO < 5 min).
2. Confirm Traffic Manager secondary endpoint health probe returns HTTP `200 OK`.

## Failover Execution
1. Trigger planned failover in Azure Site Recovery Vault (`eastus` -> `westus2`).
2. Update Traffic Manager priority or disable primary endpoint.
3. Run `python scripts/validate_rto_rpo.py` to record compliance.
