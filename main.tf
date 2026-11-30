resource "azurerm_resource_group" "main" {
  name     = "rg-linux-web-demo"
  location = "westeurope"

  tags = {
    project = "linux-web-terraform"
  }
}
