# Azure DevSecOps CI/CD Pipelines

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![Security](https://img.shields.io/badge/DevSecOps-tfsec%20%7C%20Checkov-00D2FF?style=for-the-badge)](https://aquasecurity.github.io/tfsec/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

Reusable multi-stage DevSecOps CI/CD pipeline templates for validating, scanning, cost-estimating, deploying, and drift-detecting **Multi-Region (India & USA) 3-Tier Azure Infrastructure**.

## Pipeline Architecture

```mermaid
flowchart LR
    A["1. Validate & Format"] --> B["2. Security Scan (tfsec / Checkov)"]
    B --> C["3. Cost Estimation (Infracost)"]
    C --> D["4. Terraform Apply (India & USA)"]
    D --> E["5. Scheduled Drift Detection"]
```

## Repository Structure

```text
azure-devsecops-pipelines/
├── .github/workflows/
│   └── terraform-devsecops.yml   # Multi-stage CI/CD pipeline
├── scripts/
│   ├── validate-nsg-rules.ps1    # NSG compliance check for 3-tier subnets
│   └── check-keyvault-access.py  # Key Vault soft-delete & RBAC audit
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

1. Reference `.github/workflows/terraform-devsecops.yml` in your IaC repository.
2. Configure `AZURE_CREDENTIALS` and `INFRACOST_API_KEY` in GitHub Secrets.
3. Run `scripts/validate-nsg-rules.ps1` locally before opening a PR.
