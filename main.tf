resource "azurerm_resource_group" "rg1" {
  name     = "Dinesh"
  location = "centralindia"
}



resource "azurerm_storage_account" "dineshstorage" {
  name                     = "dineshstg23"
  resource_group_name      = azurerm_resource_group.rg1.name
  location                 = azurerm_resource_group.rg1.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "staging"
  }
}
