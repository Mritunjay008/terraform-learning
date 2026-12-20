# Section 1 - Deploying Infrastructure with Terraform

The previously committed practicals are grouped in this section without changing
their Terraform configuration.

## Practical index

| No. | Practical | Code |
| --- | --- | --- |
| 1 | Azure resource group and GitHub repository | [tf-learning01](./tf-learning01/) |

## tf-learning01

- [Azure configuration](./tf-learning01/main.tf): an Azure resource group, with
  commented examples for networking and a Linux virtual machine.
- [GitHub configuration](./tf-learning01/github.tf): the Terraform-managed
  learning repository.
- [Provider lock file](./tf-learning01/.terraform.lock.hcl): the existing provider
  version selections.

Run Terraform from the `tf-learning01` folder. Its local state and provider cache
remain with the practical and are not published.

The GitHub provider currently contains owner and token placeholders. Configure
authentication securely before using it; never commit a real token.

Review any destroy plan carefully: this practical manages the learning GitHub
repository as well as Azure resources.

[Back to the course index](../README.md)
