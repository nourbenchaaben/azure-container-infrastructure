resource "azurerm_container_registry" "containerregistry" {
  tags = merge(var.tags, {
    ResourceType = "container-registry"
  })
  sku                 = "Basic"
  resource_group_name = azurerm_resource_group.myapprg.name
  name                = "containerregistry"
  location            = "eastus"
}

resource "azurerm_resource_group" "myapprg" {
  tags     = merge(var.tags, {})
  name     = "myapp-rg"
  location = "eastus"
}

resource "azurerm_container_group" "container_group" {
  tags = merge(var.tags, {
    ResourceType = "container-group"
    Instance     = "primary"
  })
  resource_group_name = azurerm_resource_group.myapprg.name
  os_type             = "Linux"
  name                = "containergroup"
  location            = "eastus"

  container {
    name   = "myapp"
    memory = 1.5
    image  = "container_registry.azurecr.io/myapp:latest"
    cpu    = 1
  }

  exposed_port {
    protocol = "TCP"
    port     = 80
  }
}

resource "azurerm_container_group" "container_group2" {
  tags = merge(var.tags, {
    ResourceType = "container-group"
    Instance     = "secondary"
  })
  resource_group_name = azurerm_resource_group.myapprg.name
  os_type             = "Linux"
  name                = "containergroup2"
  location            = "eastus"

  container {
    name   = "myapp"
    memory = 1.5
    image  = "container_registry.azurecr.io/myapp:latest"
    cpu    = 1
  }

  exposed_port {
    protocol = "TCP"
    port     = 80
  }
}

