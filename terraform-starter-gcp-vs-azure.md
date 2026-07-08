# Terraform Starter: GCP ↔ Azure, Side by Side

The same small stack — **a network, a subnet, a firewall/NSG rule, and object storage** — built in both clouds with Terraform. The point isn't the app; it's to show that once you know the *pattern*, moving between clouds is mostly swapping the provider and the resource names.

Runnable code lives in [`gcp/`](./gcp) and [`azure/`](./azure). This doc explains the mapping and the gotchas.

---

## The resource mapping

| Concept | GCP (`google`) | Azure (`azurerm`) |
|---|---|---|
| Resource container | The **project** (implicit) | **Resource group** (explicit) — `azurerm_resource_group` |
| Virtual network | `google_compute_network` | `azurerm_virtual_network` |
| Subnet | `google_compute_subnetwork` | `azurerm_subnet` |
| Firewall / security rules | `google_compute_firewall` (network-level) | `azurerm_network_security_group` + subnet association |
| Object storage | `google_storage_bucket` | `azurerm_storage_account` |

---

## The same thing, both ways

### Network + subnet

**GCP**
```hcl
resource "google_compute_network" "vpc" {
  name                    = "${var.prefix}-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "${var.prefix}-subnet"
  ip_cidr_range = "10.10.1.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}
```

**Azure**
```hcl
resource "azurerm_virtual_network" "vnet" {
  name                = "${var.prefix}-vnet"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_subnet" "subnet" {
  name                 = "${var.prefix}-subnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.10.1.0/24"]
}
```

Same idea; the Terraform *shape* (resource → attributes → references) is identical. That transferability is the whole point.

---

## Four differences worth knowing (these are interview gold)

1. **Resource groups.** Azure forces every resource into a resource group; GCP uses the project as the container. This is the first thing you'll notice porting GCP configs to Azure.

2. **Firewall model.** GCP firewall rules attach to the *network* and are allow/deny by direction. Azure NSG rules are **priority-ordered** and attach to a *subnet or NIC*, so you also need the `azurerm_subnet_network_security_group_association`. Same goal, different placement.

3. **Storage naming.** A GCS bucket name is globally unique and allows dashes. An Azure storage account name is **3–24 chars, lowercase letters and numbers only, globally unique** — no dashes. That's why the Azure config has a separate `suffix` variable.

4. **Region field.** GCP uses `region`/`zone` on the resource; Azure uses `location`, usually inherited from the resource group.

---

## How to run it

**GCP**
```bash
cd gcp
gcloud auth application-default login
terraform init
terraform apply -var="project_id=YOUR_PROJECT" -var="trusted_ip_cidr=YOUR_IP/32"
# ... inspect in console ...
terraform destroy -var="project_id=YOUR_PROJECT" -var="trusted_ip_cidr=YOUR_IP/32"
```

**Azure**
```bash
cd azure
az login
terraform init
terraform apply -var="subscription_id=YOUR_SUB_ID" -var="suffix=js01" -var="trusted_ip_cidr=YOUR_IP/32"
# ... inspect in portal ...
terraform destroy -var="subscription_id=YOUR_SUB_ID" -var="suffix=js01" -var="trusted_ip_cidr=YOUR_IP/32"
```

> ⚠️ **Always `terraform destroy` at the end of a session.** On a $50/month Azure learning budget, the resources in *this* starter cost almost nothing — but leaving VMs or (especially) a VPN Gateway running will burn the budget fast. Make destroy a reflex.

---

## Where this goes next

Extend the same pattern, one pillar at a time: add a compute/app host (Cloud Run ↔ Azure Container Apps), secrets (Secret Manager ↔ Key Vault), and monitoring (Cloud Monitoring ↔ Azure Monitor). Each addition is another row in the mapping table — and another concrete interview talking point.
