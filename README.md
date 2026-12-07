# Azure Cloud Resilience & Disaster Recovery Automation

[![Azure DR](https://img.shields.io/badge/Azure-Site%20Recovery%20%26%20DR-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://github.com/raveeshanagh0820/azure-dr-resilience-automation)
[![Terraform](https://img.shields.io/badge/IaC-Multi--Region%20Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://github.com/raveeshanagh0820/azure-dr-resilience-automation)
[![RTO RPO](https://img.shields.io/badge/BCDR-RTO%20%3C%2015m%20%7C%20RPO%20%3C%205m-10B981?style=for-the-badge)](https://github.com/raveeshanagh0820/azure-dr-resilience-automation)

> Multi-region Azure active-active/active-passive architecture, Azure Site Recovery orchestration, automated backup validation, Traffic Manager DNS failover, RTO/RPO validation scripts, and DR drill runbooks.

---

## Architecture Overview

```mermaid
flowchart LR
    USER["Global Users"] --> ATM["Azure Traffic Manager (DNS Failover)"]
    ATM -->|Primary| EAST["Primary Region: East US"]
    ATM -->|Failover| WEST["DR Region: West US 2"]
    EAST -->|Continuous Replication| ASR["Azure Site Recovery Vault"]
    ASR --> WEST
    EAST --> BACKUP["Geo-Redundant Backup & Validation"]
    VAL["RTO/RPO Validation Script"] --> ATM
```

---

## Repository Structure

```text
azure-dr-resilience-automation/
├── .gitignore
├── README.md
├── runbooks/
│   └── failover-dr-drill.md
├── scripts/
│   └── validate_rto_rpo.py
└── terraform/
    └── multi-region-dr/
        ├── main.tf
        └── terraform.tfvars.example
```

---

## Quick Start

```bash
# 1. Provision multi-region Traffic Manager & Recovery Services Vault
cd terraform/multi-region-dr
cp terraform.tfvars.example terraform.tfvars
terraform init && terraform plan -var-file="terraform.tfvars"

# 2. Validate RTO/RPO compliance targets
python ../../scripts/validate_rto_rpo.py
```
