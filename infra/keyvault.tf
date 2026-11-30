resource "azurerm_key_vault" "main" {
  name                       = "kv-barrelbook-${random_string.suffix.result}"
  resource_group_name        = azurerm_resource_group.main.name
  location                   = azurerm_resource_group.main.location
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  rbac_authorization_enabled = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
  tags                       = azurerm_resource_group.main.tags
}

resource "azurerm_role_assignment" "kv_admins_secrets_officer" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = azuread_group.aks_admins.object_id
  principal_type       = "Group"
}

resource "azurerm_user_assigned_identity" "app" {
  name                = "id-barrelbook-app"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  tags                = azurerm_resource_group.main.tags
}

resource "azurerm_role_assignment" "kv_app_secrets_user" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.app.principal_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_federated_identity_credential" "app" {
  name                      = "aks-barrelbook-sa-barrelbook"
  user_assigned_identity_id = azurerm_user_assigned_identity.app.id
  issuer                    = azurerm_kubernetes_cluster.main.oidc_issuer_url
  subject                   = "system:serviceaccount:barrelbook:barrelbook"
  audience                  = ["api://AzureADTokenExchange"]
}
