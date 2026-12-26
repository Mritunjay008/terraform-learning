resource "azurerm_resource_group" "rg-01" {
  name     = "tf-resources"
  location = "Central India"
}

resource "azurerm_public_ip" "public-ip" {
  name                = "public_ip_01"
  resource_group_name = azurerm_resource_group.rg-01.name
  location            = azurerm_resource_group.rg-01.location
  allocation_method   = "Static"
}

output "public-ip-address" {
  value = azurerm_public_ip.public-ip.ip_address
}
output "public-ip" {
  value = azurerm_public_ip.public-ip
}
