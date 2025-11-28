resource "azurerm_resource_group" "oidc-rg" {
  name     = var.oidc_rg
  location = var.oidc_location
}

resource "azurerm_storage_account" "oidc-storage-account" {
  name                            = var.oidc_storage_account
  resource_group_name             = azurerm_resource_group.oidc-rg.name
  location                        = azurerm_resource_group.oidc-rg.location
  account_tier                    = "Standard"
  account_replication_type        = "RAGRS"
  allow_nested_items_to_be_public = true
  depends_on = [
    azurerm_resource_group.oidc-rg
  ]
}

#trivy:ignore:AVD-AZU-0007 Public access required for OIDC issuer - Entra ID must fetch /.well-known/openid-configuration
resource "azurerm_storage_container" "oidc_storage_container" {
  container_access_type = "blob"
  name                  = var.oidc_storage_container
  storage_account_id    = azurerm_storage_account.oidc-storage-account.id
  depends_on = [
    azurerm_storage_account.oidc-storage-account
  ]
}
