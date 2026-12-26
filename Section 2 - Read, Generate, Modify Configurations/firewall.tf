resource "azurerm_network_security_group" "tf-nsg01" {
  name                = "tfnsg"
  location            = azurerm_resource_group.tf-rg01.location
  resource_group_name = azurerm_resource_group.tf-rg01.name
}

resource "azurerm_network_security_rule" "allow_http" {
  name                        = "AllowHTTP"
  resource_group_name         = azurerm_resource_group.tf-rg01.name
  network_security_group_name = azurerm_network_security_group.tf-nsg01.name

  priority                   = 200
  direction                  = "Inbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = "80"
  source_address_prefix      = "0.0.0.0/0"
  destination_address_prefix = "*"
}

resource "azurerm_network_security_rule" "allow_outbound" {
  name                        = "AllowOutbound"
  resource_group_name         = azurerm_resource_group.tf-rg01.name
  network_security_group_name = azurerm_network_security_group.tf-nsg01.name

  priority                   = 200
  direction                  = "Outbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = "*"
  source_address_prefix      = "0.0.0.0/0"
  destination_address_prefix = "*"
}

resource "azurerm_network_security_rule" "deny_ssh_outbound" {
  name                        = "DenySSHOutbound"
  resource_group_name         = azurerm_resource_group.tf-rg01.name
  network_security_group_name = azurerm_network_security_group.tf-nsg01.name

  priority                   = 100
  direction                  = "Outbound"
  access                     = "Deny"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = "22"
  source_address_prefix      = "0.0.0.0/0"
  destination_address_prefix = "*"
}

resource "azurerm_network_interface_security_group_association" "tf-nsg-association01" {
  network_interface_id      = azurerm_network_interface.tf-nic01.id
  network_security_group_id = azurerm_network_security_group.tf-nsg01.id
}
