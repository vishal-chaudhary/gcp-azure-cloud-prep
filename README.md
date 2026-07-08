# GCP → Azure Cloud Engineer Prep

A learning project for becoming interview-ready as a **senior cloud engineer** — learning **Google Cloud** (toward the Associate Cloud Engineer cert) while targeting **Azure** roles, and treating the two as one skill set expressed in two clouds.

The bet: cloud concepts transfer, and **Terraform is cloud-agnostic** — so building on GCP and mirroring to Azure produces cert progress, a portfolio project, and cross-cloud fluency from a single stream of work.

## What's in here

| File | What it is |
|---|---|
| [`ROADMAP.md`](./ROADMAP.md) | The balanced prep plan — six equally-weighted competency pillars, cert + build interleaved |
| [`terraform-starter-gcp-vs-azure.md`](./terraform-starter-gcp-vs-azure.md) | Side-by-side explainer: the same stack in both clouds, with the mapping and the gotchas |
| [`gcp/`](./gcp) | Runnable Terraform: VPC + subnet + firewall + storage bucket |
| [`azure/`](./azure) | The mirror: resource group + VNet + subnet + NSG + storage account |

## The idea in one table

| Concept | GCP | Azure |
|---|---|---|
| Network | `google_compute_network` | `azurerm_virtual_network` |
| Firewall | `google_compute_firewall` | `azurerm_network_security_group` |
| Object storage | `google_storage_bucket` | `azurerm_storage_account` |
| Secrets | Secret Manager | Key Vault |
| Identity | Service accounts / IAM | Managed Identities / RBAC |
| Serverless app | Cloud Run | Azure Container Apps |
| Monitoring | Cloud Monitoring + Logging | Azure Monitor + Log Analytics |

## Quick start

```bash
# GCP
cd gcp && terraform init
terraform apply -var="project_id=YOUR_PROJECT" -var="trusted_ip_cidr=YOUR_IP/32"

# Azure
cd azure && terraform init
terraform apply -var="subscription_id=YOUR_SUB" -var="suffix=js01" -var="trusted_ip_cidr=YOUR_IP/32"
```

> Always `terraform destroy` when you're done a session — especially on a small Azure learning budget.

## Status

Work in progress — building it out one pillar at a time (see the roadmap).
