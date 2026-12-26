# Section 1 - Deploying Infrastructure with Terraform

The introductory source examples are grouped in this section for reference.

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
Run actual Terraform practicals from the local `practical` folder. Generated
provider caches and lock files are omitted from these reference folders.
Existing local state files remain private and are not published.

The GitHub provider currently contains owner and token placeholders. Configure
authentication securely before using it; never commit a real token.

Review any destroy plan carefully: this practical manages the learning GitHub
repository as well as Azure resources.

## tf-learning02

- [Azure configuration](./tf-learning02/main.tf): an Azure resource group in
  South India, with commented networking and Linux virtual machine examples.
[Back to the course index](../README.md)
