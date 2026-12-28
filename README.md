# Azure Virtual Network Terraform Project

Imports and manages existing Azure networking infrastructure (resource groups, virtual networks, and subnets) using Terraform with a root (parent) module and a reusable child module driven by `for_each` maps of objects in `terraform.tfvars`.   

## Purpose

- Maintain existing Azure infrastructure imported via `aztfexport` without recreating or disrupting resources.
- Separate environment values (`terraform.tfvars`) from reusable module logic (`./modules/azurerm_virtual_network/`).
- Support adding or updating resource groups, virtual networks, and subnets declaratively by editing `terraform.tfvars`.

## Tools & Versions

- **Terraform:** `>= 1.5.0` (verified with `v1.16.3`)
- **HashiCorp AzureRM Provider:** `hashicorp/azurerm` `5.11.0`
- **Azure Export for Terraform (`aztfexport`):** `v0.21.1` (used for the initial import)
- **Azure CLI (`az`):** Used for authentication against the target subscription

## Project Structure

```text
.
├── main.tf                         # Resource groups & child module invocation (for_each)
├── variables.tf                    # Input variable schemas (maps of objects)
├── outputs.tf                      # Root outputs (RG IDs, VNet details & subnet IDs)
├── providers.tf                    # AzureRM provider configuration
├── versions.tf                     # Terraform, provider constraints & azurerm remote backend
├── terraform.tfvars                # Environment values (git-ignored)
├── .terraform.lock.hcl             # Locked provider versions
├── .gitignore                      # Standard Terraform ignore rules
└── modules/
    └── azurerm_virtual_network/    # Reusable child module for VNet + subnets
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Currently Managed Resources

Defined in `terraform.tfvars`:

- **Resource groups:** `rg-lb-15-Jun-2026` (`rg_lb_test`), `rg-lb-uat` (`rg_lb_uat`)
- **Virtual network:** `vnet-lb-test` (`10.0.0.0/16`, `centralindia`)
- **Subnets:** `AzureBastionSubnet` (`10.0.1.0/26`), `vm-subnet` (`10.0.0.0/24`), `vm-subnet-1` (`10.0.3.0/24`)

## Remote Backend

Terraform state is configured to use an Azure Storage (`azurerm`) remote backend in `versions.tf`:

- **Resource group:** `rg-tf-backend`
- **Storage account:** `mytfbackend01`
- **Container:** `test-tfstate`
- **State key:** `test.vnet-lb-test-latest.terraform.tfstate`

## Usage

1. Authenticate with Azure CLI:
   ```powershell
   az login
   az account set --subscription <SUBSCRIPTION_ID>
   ```
2. Initialize (use `-migrate-state` if migrating an existing local state file to the remote backend):
   ```powershell
   terraform init
   ```
3. Validate and preview changes:
   ```powershell
   terraform validate
   terraform plan
   ```
4. Apply approved changes:
   ```powershell
   terraform apply
   ```

## Notes

- `terraform.tfvars`, `*.tfstate*`, `.vscode/`, and `aztfexport` scratch files are excluded via `.gitignore`.
- Initial import was performed with:
  ```powershell
  aztfexport resource-group --module-path azurerm_virtual_network --append --non-interactive --plain-ui --provider-version 5.11.0 --subscription-id <SUBSCRIPTION_ID> rg-lb-15-Jun-2026
  ```
- To scale out with additional VNets or subnets, add entries to `resource_groups` or `virtual_networks` in `terraform.tfvars`.
