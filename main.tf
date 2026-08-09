resource "azurerm_resource_group" "rgnw" {
  for_each = var.rgs
  name     = each.value.name
  location = each.value.location

}
resource "azurerm_virtual_network" "virtual" {
  depends_on          = [azurerm_resource_group.rgnw]
  for_each            = var.vnet
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
  dns_servers         = each.value.dns_servers

}
resource "azurerm_subnet" "sub" {
  depends_on           = [azurerm_virtual_network.virtual]
  for_each             = var.subnet
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes

}