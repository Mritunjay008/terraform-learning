# Section 1 - Deploying Infrastructure with Terraform

The introductory practicals are grouped in this section without changing
their Terraform configuration.

## Practical index

| No. | Practical | Code |
| --- | --- | --- |
| 1 | Azure resource group and GitHub repository | [tf-learning01](./tf-learning01/) |
| 2 | Azure resource group in South India | [tf-learning02](./tf-learning02/) |

## tf-learning01

- [Azure configuration](./tf-learning01/main.tf): an Azure resource group, with
  commented examples for networking and a Linux virtual machine.
- [GitHub configuration](./tf-learning01/github.tf): the Terraform-managed
  learning repository.
- [Provider lock file](./tf-learning01/.terraform.lock.hcl): the existing provider
  version selections.

Run Terraform from each practical's own folder. Local state and provider caches
remain with their practicals and are not published.

The GitHub provider currently contains owner and token placeholders. Configure
authentication securely before using it; never commit a real token.

Review any destroy plan carefully: this practical manages the learning GitHub
repository as well as Azure resources.

## tf-learning02

- [Azure configuration](./tf-learning02/main.tf): an Azure resource group in
  South India, with commented networking and Linux virtual machine examples.
- [Provider lock file](./tf-learning02/.terraform.lock.hcl): the existing AzureRM
  provider version selection.

[Back to the course index](../README.md)
