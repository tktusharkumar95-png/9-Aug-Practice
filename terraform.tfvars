rgs = {
  rg = {
    name     = "rg-tushar"
    location = "central india"
  }
  rg1 ={
    name = "rg-git"
    location = "central india"
  }
}
vnet = {
  vnet1 = {
    name                = "tushar-vnet"
    location            = "central india"
    resource_group_name = "rg-tushar"
    address_space       = ["10.0.0.0/16"]
    dns_servers         = ["10.0.0.4", "10.0.0.5"]
  }
}
subnet = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-tushar"
    virtual_network_name = "tushar-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "backend-subnet"
    resource_group_name  = "rg-tushar"
    virtual_network_name = "tushar-vnet"
    address_prefixes     = ["10.0.2.0/24"]
  }
}