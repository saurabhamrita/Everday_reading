resource "azurerm_resource_group" "rg1" {
for_each = var.rg_dinesh
  name     = each.value.name
  location = each.value.location
}

