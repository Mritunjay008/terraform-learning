resource "azurerm_public_ip" "tf-publicip01" {
  name                = "tfpublicip"
  resource_group_name = azurerm_resource_group.tf-rg01.name
  location            = azurerm_resource_group.tf-rg01.location
  allocation_method   = "Static"
  sku                 = "Standard"
  ip_version          = "IPv4"
}

resource "azurerm_network_interface" "tf-nic01" {
  name                = "tfnic"
  location            = azurerm_resource_group.tf-rg01.location
  resource_group_name = azurerm_resource_group.tf-rg01.name

  ip_configuration {
    name                          = "tfipconfig"
    subnet_id                     = azurerm_subnet.tf-subnet01.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.tf-publicip01.id
  }
}

output "vm_public_ip" {
  description = "Static public IPv4 address associated with the VM's NIC."
  value       = azurerm_public_ip.tf-publicip01.ip_address
}
