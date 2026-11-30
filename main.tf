resource "azurerm_resource_group" "main" {
  name     = "rg-linux-web-demo"
  location = "westeurope"

  tags = {
    project = "linux-web-terraform"
  }
}

resource "azurerm_virtual_network" "main" {
  name                = "vnet-linux-web"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_subnet" "web" {
  name                 = "snet-web"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.10.1.0/24"]
}
