# Section 2 - Read, Generate, Modify Configurations

The next practicals will go in this section, following the course topics with
Azure equivalents where cloud resources are needed.

## Practical index

The current Azure practical covers networking, NSG rules, public IP associations,
resource attributes, and outputs.

- [Variable demo](./variable-demo/): Reference-only NSG code using input variables.
- [tfvars demo](./tfvars/): Reference-only variable declarations and sample values.

For future practicals, use separate `tf-learningNN` folders, starting with
`tf-learning03`. Keep state and credentials out of Git.

## Current practical

The files directly in this section contain reference code for the Azure practical:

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

The default AzureRM provider example is in `vm.tf`. When using these examples in
the active practical, remember that `outputs.tf` declares additional resources;
it does not only display outputs, and its public IP is not associated with the VM.

If using the public IP example in the active practical, after applying use
`terraform output -raw vm_public_ip` to see the address.
The public IP does not open ports or install a web server; NSG rules still apply.
The VM and public IP resources can incur charges after deployment.

## Variable demo

[central-file.tf](./variable-demo/central-file.tf) declares the location, resource
names, web ports, and allowed web source. [variable-demo.tf](./variable-demo/variable-demo.tf)
shows how to use those inputs for a resource group, NSG, inbound web allow rule,
and outbound SSH deny rule.

This folder is for reading the code, not for running Terraform. It keeps only
the variable declarations and resource examples, without provider setup, cache,
or lock files. The example does not associate the NSG with a VM, NIC, or subnet.

Use the examples with the provider configuration in the local `practical` folder
when doing an actual deployment. Azure authentication and subscription selection
must be configured locally.

## Variable definition files

[variables.tf](./tfvars/variables.tf) declares required inputs without defaults.
[variable-definition-file.tf](./tfvars/variable-definition-file.tf) uses those inputs
in a resource group. [terraform.tfvars](./tfvars/terraform.tfvars) supplies
non-sensitive sample values for those inputs.

This folder is reference-only. Use the files with the provider configuration in
the active local `practical` folder to run the example. Terraform automatically
loads `terraform.tfvars` from its working folder.

Only this teaching example's variable file is included in Git. Keep credentials
and private values in ignored local files, not in this published sample.

[Back to the course index](../README.md)
