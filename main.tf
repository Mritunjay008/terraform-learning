# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}

# Resource group
resource "azurerm_resource_group" "tf-rg01" {
  name     = "tf-learn01"
  location = "Central India"
}

# resource "azurerm_virtual_network" "tf-vnet01" {
#   name                = "tfvnet"
#   address_space       = ["10.0.0.0/16"]
#   location            = azurerm_resource_group.tf-rg01.location
#   resource_group_name = azurerm_resource_group.tf-rg01.name
# }

# resource "azurerm_subnet" "tf-subnet01" {
#   name                 = "tfsubnet"
#   resource_group_name  = azurerm_resource_group.tf-rg01.name
#   virtual_network_name = azurerm_virtual_network.tf-vnet01.name
#   address_prefixes     = ["10.0.2.0/24"]
# }

# resource "azurerm_network_interface" "tf-nic01" {
#   name                = "tfnic"
#   location            = azurerm_resource_group.tf-rg01.location
#   resource_group_name = azurerm_resource_group.tf-rg01.name

#   ip_configuration {
#     name                          = "tfipconfig"
#     subnet_id                     = azurerm_subnet.tf-subnet01.id
#     private_ip_address_allocation = "Dynamic"
#   }
# }

# resource "azurerm_linux_virtual_machine" "tf-vm01" {
#   name                = "tfvm"
#   resource_group_name = azurerm_resource_group.tf-rg01.name
#   location            = azurerm_resource_group.tf-rg01.location
#   size                = "Standard_D4_v5"
#   admin_username      = "adminuser"
#   network_interface_ids = [
#     azurerm_network_interface.tf-nic01.id,
#   ]

#   admin_ssh_key {
#     username   = "adminuser"
#     public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
#   }

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = "22_04-lts"
#     version   = "latest"
#   }
#   tags = { "name" = "My-first-vm" }
# }