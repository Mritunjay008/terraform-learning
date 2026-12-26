terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "firewall_demo" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_network_security_group" "firewall_demo" {
  name                = var.nsg_name
  location            = azurerm_resource_group.firewall_demo.location
  resource_group_name = azurerm_resource_group.firewall_demo.name
}

resource "azurerm_network_security_rule" "allow_web" {
  name                        = "AllowWeb"
  resource_group_name         = azurerm_resource_group.firewall_demo.name
  network_security_group_name = azurerm_network_security_group.firewall_demo.name

  priority                   = 200
  direction                  = "Inbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_ranges    = var.web_ports
  source_address_prefix      = var.web_source
  destination_address_prefix = "*"
}

resource "azurerm_network_security_rule" "deny_outbound_ssh" {
  name                        = "DenyOutboundSSH"
  resource_group_name         = azurerm_resource_group.firewall_demo.name
  network_security_group_name = azurerm_network_security_group.firewall_demo.name

  priority                   = 100
  direction                  = "Outbound"
  access                     = "Deny"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = "22"
  source_address_prefix      = "*"
  destination_address_prefix = "*"
}