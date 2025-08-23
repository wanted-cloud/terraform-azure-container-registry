/*
 * # wanted-cloud/terraform-azure-container-registry
 * 
 * Terraform building block module for management of Azure Container Registry and related resources.
 */

resource "azurerm_container_registry" "this" {
  name                          = var.name
  resource_group_name           = data.azurerm_resource_group.this.name
  location                      = var.location != "" ? var.location : data.azurerm_resource_group.this.location
  sku                           = var.sku_name
  admin_enabled                 = var.admin_enabled
  public_network_access_enabled = var.public_network_access_enabled
  quarantine_policy_enabled     = var.quarantine_policy_enabled
  retention_policy_in_days      = var.sku_name == "Premium" ? var.retention_policy_in_days : null
  trust_policy_enabled          = var.trust_policy_enabled
  zone_redundancy_enabled       = var.zone_redundancy_enabled
  export_policy_enabled         = var.export_policy_enabled
  anonymous_pull_enabled        = var.anonymous_pull_enabled
  data_endpoint_enabled         = var.data_endpoint_enabled
  tags                          = merge(local.metadata.tags, var.tags)

  dynamic "identity" {
    for_each = var.identity_type != "" ? [var.identity_type] : []
    content {
      type         = identity.value
      identity_ids = var.user_assigned_identity_ids
    }
  }

  dynamic "georeplications" {
    for_each = { for region in var.geo_replications : region.location => region }
    content {
      location                  = georeplications.value.location
      regional_endpoint_enabled = georeplications.value.regional_endpoint_enabled
      zone_redundancy_enabled   = georeplications.value.zone_redundancy_enabled
      tags                      = merge(local.metadata.tags, georeplications.value.tags)
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_container_registry"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_container_registry"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_container_registry"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_container_registry"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}