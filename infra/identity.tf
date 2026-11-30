data "azurerm_client_config" "current" {}
data "azuread_client_config" "current" {}

resource "azuread_group" "aks_admins" {
  display_name     = "barrelbook-aks-admins"
  description      = "Cluster administrators for aks-barrelbook"
  security_enabled = true
  owners           = [data.azuread_client_config.current.object_id]
}

resource "azuread_group_member" "aks_admins_me" {
  group_object_id  = azuread_group.aks_admins.object_id
  member_object_id = data.azuread_client_config.current.object_id
}

resource "azurerm_role_assignment" "aks_admins_cluster_user" {
  scope                = azurerm_kubernetes_cluster.main.id
  role_definition_name = "Azure Kubernetes Service Cluster User Role"
  principal_id         = azuread_group.aks_admins.object_id
  principal_type       = "Group"
}

resource "azurerm_role_assignment" "aks_admins_cluster_admin" {
  scope                = azurerm_kubernetes_cluster.main.id
  role_definition_name = "Azure Kubernetes Service RBAC Cluster Admin"
  principal_id         = azuread_group.aks_admins.object_id
  principal_type       = "Group"
}