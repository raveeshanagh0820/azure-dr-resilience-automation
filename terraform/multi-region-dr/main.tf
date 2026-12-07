resource "azurerm_resource_group" "dr_rg" {
  name     = var.resource_group_name
  location = var.primary_location
}

resource "azurerm_recovery_services_vault" "asr_vault" {
  name                = var.vault_name
  location            = var.dr_location
  resource_group_name = azurerm_resource_group.dr_rg.name
  sku                 = "Standard"
  soft_delete_enabled = true
}

resource "azurerm_traffic_manager_profile" "dr_tm" {
  name                   = var.traffic_manager_name
  resource_group_name    = azurerm_resource_group.dr_rg.name
  traffic_routing_method = "Priority"

  dns_config {
    relative_name = var.traffic_manager_name
    ttl           = 30
  }

  monitor_config {
    protocol                     = "HTTPS"
    port                         = 443
    path                         = "/health"
    interval_in_seconds          = 10
    timeout_in_seconds           = 5
    tolerated_number_of_failures = 3
  }
}

variable "resource_group_name" { type = string }
variable "primary_location" { type = string }
variable "dr_location" { type = string }
variable "vault_name" { type = string }
variable "traffic_manager_name" { type = string }
