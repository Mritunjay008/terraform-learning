# Section 2 - Read, Generate, Modify Configurations

The next practicals will go in this section, following the course topics with
Azure equivalents where cloud resources are needed.

## Practical index

The current Azure practical covers networking, NSG rules, public IP associations,
resource attributes, and outputs.

- [Variable demo](./variable-demo/): A standalone NSG practical using input variables.

For future practicals, use separate `tf-learningNN` folders, starting with
`tf-learning03`. Keep state and credentials out of Git.

## Current practical

The current example runs directly from this section's folder:

- [vm.tf](./vm.tf): Azure provider, resource group, virtual network, subnet, and VM.
- [firewall.tf](./firewall.tf): NSG, traffic rules, and the NIC-to-NSG association.
- [public_ip.tf](./public_ip.tf): Standard static public IPv4 address, the existing
  NIC with its public IP association, and the `vm_public_ip` output.
- [attributes.tf](./attributes.tf): A second virtual network and subnet, using
  attributes from the existing resource group and virtual network.
- [outputs.tf](./outputs.tf): A separate resource group and public IP for learning
  outputs; displays the IP address and the full public IP resource object.

Terraform loads all `.tf` files in this folder together. The NIC keeps the same
resource address when moved between files, so the file move alone does not
recreate it.

The default AzureRM provider is configured once in `vm.tf`. The resources in
`outputs.tf` are also created when applying this folder; that file does not only
display outputs, and its public IP is not associated with the VM.

After applying, use `terraform output -raw vm_public_ip` to see the address.
The public IP does not open ports or install a web server; NSG rules still apply.
The VM and public IP resources can incur charges after deployment.

## Variable demo

[central-file.tf](./variable-demo/central-file.tf) declares the location, resource
names, web ports, and allowed web source. [variable-demo.tf](./variable-demo/variable-demo.tf)
configures AzureRM and creates a resource group, NSG, inbound web allow rule, and
outbound SSH deny rule.

This folder has its own Terraform module and state. It does not load the parent
folder's configuration or associate its NSG with an existing VM, NIC, or subnet.
Azure authentication and subscription selection must be configured locally.

Run from this section's folder:

```powershell
terraform -chdir=variable-demo init
terraform -chdir=variable-demo validate
terraform -chdir=variable-demo plan
```

[Back to the course index](../README.md)
