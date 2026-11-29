resource "azurerm_resource_group" "main" {
  name     = "rg-barrelbook"
  location = var.location

  tags = {
    project    = "barrelbook"
    managed_by = "terraform"
  }
}