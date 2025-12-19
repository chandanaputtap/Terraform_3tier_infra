resource "azurerm_network_security_group" "nsg" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_network_security_rule" "allow_my_ip" {
  for_each = toset(var.allowed_ports)

  name                        = "Allow-My-IP-${each.value}"
  priority                    = 100 + index(var.allowed_ports, each.value)
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range            = "*"
  destination_port_range       = each.value
  source_address_prefix        = var.allowed_ip
  destination_address_prefix   = "*"

  resource_group_name          = var.resource_group_name
  network_security_group_name  = azurerm_network_security_group.nsg.name
}
