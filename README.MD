# Multi-Environment Terraform Deployment

This repository contains a small Terraform project and Azure pipeline YAML to create and manage a reusable, multi-environment Azure network stack (resource group, virtual network, subnet, and network security group).

## Overview

- Purpose: provide a simple, opinionated example of managing environment-specific infrastructure with Terraform and Azure Pipelines.
- Environments: `test`, `dev`, `prod` — each has a separate `*.tfvars` file.
- Backend: Terraform state is configured to use the Azure Storage backend (see `provider.tf`).

## Repository Layout

- `main.tf` — Terraform resources (resource group, vnet, subnet, NSG).
- `variables.tf` — variable declarations and types.
- `provider.tf` — provider configuration and Azure backend settings.
- `test.tfvars`, `dev.tfvars`, `prod.tfvars` — environment-specific variable values.
- `azure-pipelines.yml` — pipeline to plan/apply across environments.
- `delete-resource-pipelines.yml` — pipeline that runs Terraform destroy for each environment.

## Prerequisites

- Azure subscription and a service connection for your CI (example: `Packer-project2`).
- Terraform installed (recommended v1.0+).
- Azure CLI configured (for local work) and the appropriate permissions to create resource groups, networking, and storage.

## Quick local workflow

1. Initialize Terraform (choose backend config values as needed):

```bash
terraform init -backend-config="storage_account_name=hamdastorage" \
  -backend-config="container_name=tfstate" -backend-config="key=terraform.tfstate"
```

2. Plan for a target environment (example: test):

```bash
terraform plan -var-file=test.tfvars -out=tfplan
```

3. Apply the plan:

```bash
terraform apply -auto-approve tfplan
```

4. To destroy an environment locally:

```bash
terraform plan -var-file=test.tfvars -destroy -out=destroy.tfplan
terraform apply -auto-approve destroy.tfplan
```

## Azure Pipelines

- `azure-pipelines.yml` contains stages for Test → Dev → Prod, with manual approvals before Prod.
- `delete-resource-pipelines.yml` contains pipeline stages that run destroy for each environment; used when you want CI-driven teardown.

## Variables

- `resource_group_name`, `location`, `azurerm_virtual_network_name`, `VNET_address_space`, `azurerm_subnet_name`, `Subnet_address_prefixes`, `azurerm_network_security_group_name` are declared in `variables.tf`. Adjust the `*.tfvars` files per environment.

## Security & Best Practices

- Do not commit secrets or service principal credentials to the repo.
- Use separate state containers or keys per environment (the pipeline shows distinct container names: `devtfstate`, `prodtfstate`, etc.).
- Use least privilege for CI service principals.

## Troubleshooting

- If you see authentication issues, sign in with `az login` locally or verify the service connection in Azure DevOps.
- For backend errors, confirm the storage account, container, and access keys are correct and that the container exists.

## Next steps

- Customize network ranges in each `*.tfvars` file to match your design.
- Extend `main.tf` to add subnets, NSG rules, or other Azure resources.
