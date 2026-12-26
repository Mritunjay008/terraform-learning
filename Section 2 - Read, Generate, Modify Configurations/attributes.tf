resource "azurerm_virtual_network" "tf-vnet02" {
  name                = "tfvnet2"
  address_space       = ["10.1.0.0/16"]
  location            = azurerm_resource_group.tf-rg01.location
  resource_group_name = azurerm_resource_group.tf-rg01.name
}

resource "azurerm_subnet" "tf-subnet02" {
  name                 = "tfsubnet2"
  resource_group_name  = azurerm_resource_group.tf-rg01.name
  virtual_network_name = azurerm_virtual_network.tf-vnet02.name
  address_prefixes     = ["10.1.2.0/24"]
}