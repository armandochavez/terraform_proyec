/*
resource "azurerm_container_app_environment" "cae_01" {
  name                = var.cae_01_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg_01.name
  
  tags = var.tags
}
*/

data "azurerm_container_app_environment" "cae_01" {
  name = "env-javier"
  resource_group_name = "rg-javierhuaman"
}
resource "azurerm_container_app" "aca_01" {
  name                         = var.aca_01_name
 // container_app_environment_id = azurerm_container_app_environment.cae_01.id
  container_app_environment_id = data.azurerm_container_app_environment.cae_01.id
  resource_group_name          = azurerm_resource_group.rg_01.name
  revision_mode                = "Single"
  #workload_profile_name        = "Consumption"
  template {
    min_replicas = 1
    container {
      name   = "proyecto-achavez"
      image  = "docker.io/armandochavezm/img-proyecto-achavez:v2"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }
  ingress {
    external_enabled           = true
    target_port                = 5000
    allow_insecure_connections = false

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }

  }
  lifecycle {
    ignore_changes = [
      template[0].container[0].volume_mounts,
      template[0].volume,
      secret,
      template[0].container[0].env
    ]
  }
}