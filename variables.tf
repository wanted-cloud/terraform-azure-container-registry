variable "name" {
  description = "Name of the Azure Container Registry service."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which the Azure Container Registry service will be created."
  type        = string
}

variable "location" {
  description = "Location of the resource group in which the Azure Container Registry service will be created, if not set it will be the same as the resource group."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to be applied to the Azure Container Registry service."
  type        = map(string)
  default     = {}
}

variable "sku_name" {
  description = "SKU name for the Azure Container Registry service. Default is 'Standard'."
  type        = string
  default     = "Standard"

}

variable "admin_enabled" {
  description = "Whether to enable the admin user for the Azure Container Registry service."
  type        = bool
  default     = false

}

variable "public_network_access_enabled" {
  description = "Whether to enable public network access for the Azure Container Registry service."
  type        = bool
  default     = false
}

variable "quarantine_policy_enabled" {
  description = "Whether to enable quarantine policy for the Azure Container Registry service."
  type        = bool
  default     = false

}

variable "retention_policy_in_days" {
  description = "Retention policy in days for the Azure Container Registry service. Default is 30 days."
  type        = number
  default     = 7

}

variable "trust_policy_enabled" {
  description = "Whether to enable trust policy for the Azure Container Registry service."
  type        = bool
  default     = false

}

variable "zone_redundancy_enabled" {
  description = "Whether to enable zone redundancy for the Azure Container Registry service."
  type        = bool
  default     = false

}

variable "export_policy_enabled" {
  description = "Whether to enable export policy for the Azure Container Registry service."
  type        = bool
  default     = true

}

variable "anonymous_pull_enabled" {
  description = "Whether to enable anonymous pull for the Azure Container Registry service."
  type        = bool
  default     = false
}

variable "data_endpoint_enabled" {
  description = "Whether to enable data endpoint for the Azure Container Registry service."
  type        = bool
  default     = false

}

variable "network_rule_bypass_options" {
  description = "Network rule bypass options for the Azure Container Registry service. Default is 'AzureServices'."
  type        = string
  default     = "AzureServices"
}

variable "geo_replications" {
  description = "Geo-replication settings for the Azure Container Registry service."
  type = list(object({
    location                        = string
    global_endpoint_routing_enabled = optional(bool, false)
    zone_redundancy_enabled         = optional(bool, true)
    tags                            = optional(map(string), {})
  }))
  default = []
}

variable "identity_type" {
  description = "Type of identity to use for the Azure service plan."
  type        = string
  default     = ""
}

variable "user_assigned_identity_ids" {
  description = "List of user assigned identity IDs for the Azure service plan."
  type        = list(string)
  default     = []
}