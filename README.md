
# Azure Key Vault Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Service-Key%20Vault-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Status-Active-success" />
</p>

## Overview

This Terraform module creates and manages Azure Key Vault resources using reusable and configurable Terraform code.

Azure Key Vault is a cloud service used to securely store and manage:
- Secrets
- Encryption keys
- Certificates

This module follows a reusable infrastructure-as-code approach and supports multiple Key Vault instances using `for_each`.

## Features

- Create multiple Azure Key Vaults using `for_each`.
- Existing Resource Group lookup using data blocks.
- Environment-based resource naming.
- Azure RBAC authorization support.
- Public network access configuration.
- Soft delete configuration.
- Purge protection support.
- Configurable SKU (Standard or Premium).
- Disk encryption support.
- Deployment and template deployment settings.
- Custom resource tags.

## Repository Structure

```text
Azure-Key-Vault-Terraform-Module/
│
├── main.tf
├── variable.tf
├── output.tf
├── README.md
└── .gitignore
```

## Prerequisites

Before using this module, make sure you have:

- An active Azure subscription.
- Terraform installed.
- Azure CLI installed.
- AzureRM Terraform Provider configured.
- Existing Azure Resource Group.
- Required Azure permissions to create Key Vault resources.

## Module Usage

Add the following module block to your environment's `main.tf`:

```hcl
module "key_vault" {
  source = "git::https://github.com/SukhjiwanSinghAulakh/Azure-Key-Vault-Terraform-Module.git"

  environment = var.environment
  key_vaults  = var.key_vaults
}
```

## Environment Configuration

### variable.tf

```hcl
variable "environment" {
  description = "Environment name"
  type        = string
}

variable "key_vaults" {
  description = "Azure Key Vault configurations"

  type = map(object({

    name                = string
    resource_group_name = string
    tenant_id           = string

    sku_name = optional(string, "standard")

    rbac_authorization_enabled = optional(bool, true)

    public_network_access_enabled = optional(bool, false)

    soft_delete_retention_days = optional(number, 90)

    purge_protection_enabled = optional(bool, true)

    enabled_for_disk_encryption = optional(bool, false)

    enabled_for_deployment = optional(bool, false)

    enabled_for_template_deployment = optional(bool, false)

    tags = optional(map(string), {})
  }))
}
```

### terraform.tfvars

Example configuration for Development environment:

```hcl
environment = "dev"

key_vaults = {

  micro = {

    name                = "micro"
    resource_group_name = "dev-rg-india"

    # Azure Tenant ID
    tenant_id = "<your-tenant-id>"

    # Key Vault SKU
    sku_name = "standard"

    # Enable Azure RBAC authorization
    rbac_authorization_enabled = true

    # Disable public network access
    public_network_access_enabled = false

    # Soft delete retention period
    soft_delete_retention_days = 90

    # Enable purge protection
    purge_protection_enabled = true

    # Disk encryption setting
    enabled_for_disk_encryption = false

    # Deployment setting
    enabled_for_deployment = false

    # Template deployment setting
    enabled_for_template_deployment = false

    # Resource tags
    tags = {
      Project     = "nxtops-on-micro-Terraform"
      Environment = "Dev"
      ManagedBy   = "Terraform"
    }
  }
}
```

## Naming Convention

The module generates Key Vault names using the following naming convention:

```text
<environment>-kv-<name>
```

Example:

```text
dev-kv-micro
```

Note: Azure Key Vault names must be globally unique and follow Azure naming restrictions.

## Inputs

| Name | Description | Type | Default |
|---|---|---|---|
| environment | Environment name | string | Required |
| key_vaults | Key Vault configuration map | map(object) | Required |
| name | Key Vault name suffix | string | Required |
| resource_group_name | Existing Resource Group name | string | Required |
| tenant_id | Azure Tenant ID | string | Required |
| sku_name | Key Vault SKU | string | standard |
| rbac_authorization_enabled | Enable Azure RBAC | bool | true |
| public_network_access_enabled | Enable public network access | bool | false |
| soft_delete_retention_days | Soft delete retention | number | 90 |
| purge_protection_enabled | Enable purge protection | bool | true |
| enabled_for_disk_encryption | Enable disk encryption | bool | false |
| enabled_for_deployment | Enable VM deployment | bool | false |
| enabled_for_template_deployment | Enable template deployment | bool | false |
| tags | Resource tags | map(string) | {} |

## Outputs

| Output | Description |
|---|---|
| `key_vault_ids` | Key Vault resource IDs |
| `key_vault_names` | Key Vault names |
| `key_vault_uris` | Key Vault vault URIs |

Access module outputs using:

```hcl
module.key_vault.key_vault_ids
module.key_vault.key_vault_names
module.key_vault.key_vault_uris
```

Example:

```hcl
module.key_vault.key_vault_ids["micro"]
```

## Security Best Practices

- Enable Azure RBAC authorization.
- Disable public network access when using Private Endpoints.
- Enable soft delete.
- Enable purge protection.
- Assign only the required RBAC roles.
- Avoid storing credentials or secrets in Terraform code.
- Use Azure Private Endpoint for private connectivity.
- Use Azure Private DNS Zone for private name resolution.

## Private Endpoint Integration

This module can be integrated with the Azure Private Endpoint Terraform module.

GitHub Repository:

[Azure Private Endpoint Terraform Module](https://github.com/SukhjiwanSinghAulakh/Azure-Private-Endpoint-Terraform-Module)

Example integration:

```hcl
module "private_endpoint" {
  source = "git::https://github.com/SukhjiwanSinghAulakh/Azure-Private-Endpoint-Terraform-Module.git"

  environment = var.environment

  private_endpoints = var.private_endpoints
}
```

Use the Key Vault resource ID as the Private Endpoint's `private_connection_resource_id`.

## Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Format Terraform files:

```bash
terraform fmt -recursive
```

Validate configuration:

```bash
terraform validate
```

Review execution plan:

```bash
terraform plan
```

Deploy infrastructure:

```bash
terraform apply
```

Destroy infrastructure:

```bash
terraform destroy
```

## Important Notes

- Resource Group must exist before deploying this module.
- Tenant ID must belong to the Azure subscription's tenant.
- Key Vault names must be globally unique.
- Disabling public network access requires a suitable private connectivity path for clients.
- Creating the Key Vault does not automatically assign RBAC permissions to users or applications.
- Terraform execution identity must have the required Azure permissions.
- Purge protection prevents permanent deletion during its protection period.

## Author

**Sukhjiwan Singh**

GitHub: [SukhjiwanSinghAulakh](https://github.com/SukhjiwanSinghAulakh)

## License

This project is available for learning and infrastructure automation purposes.
