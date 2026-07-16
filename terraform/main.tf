data "azurerm_client_config" "current" {}

# 1. RESOURCE GROUP
resource "azurerm_resource_group" "this" {
  name     = "rg-${var.project_name}-${var.environment}"
  location = var.location
  tags     = var.tags
}

# 2. STORAGE ACCOUNT (ADLS Gen2) - equivalent to GCS data lake
resource "azurerm_storage_account" "datalake" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.this.name
  location                 = azurerm_resource_group.this.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  is_hns_enabled           = true
  tags                     = var.tags
}

resource "azurerm_storage_data_lake_gen2_filesystem" "raw" {
  name               = "raw"
  storage_account_id = azurerm_storage_account.datalake.id
}

resource "azurerm_storage_data_lake_gen2_filesystem" "processed" {
  name               = "processed"
  storage_account_id = azurerm_storage_account.datalake.id
}

resource "azurerm_storage_data_lake_gen2_filesystem" "curated" {
  name               = "curated"
  storage_account_id = azurerm_storage_account.datalake.id
}

# 3. EVENT HUBS (Kafka-compatible) - equivalent to Kafka broker
resource "azurerm_eventhub_namespace" "this" {
  name                = "evhns-${var.project_name}-${var.environment}"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  sku                 = var.eventhub_sku
  capacity            = 1
  tags                = var.tags
}

resource "azurerm_eventhub" "trades" {
  name                = "crypto-trades"
  namespace_id        = azurerm_eventhub_namespace.this.id
  partition_count     = var.eventhub_partition_count
  message_retention   = 1
}

resource "azurerm_eventhub_authorization_rule" "trades_send_listen" {
  name                = "producer-consumer-rule"
  namespace_name      = azurerm_eventhub_namespace.this.name
  eventhub_name       = azurerm_eventhub.trades.name
  resource_group_name = azurerm_resource_group.this.name
  listen              = true
  send                = true
  manage              = false
}

# 4. KEY VAULT
resource "azurerm_key_vault" "this" {
  name                       = "kv-${var.project_name}-${var.environment}"
  location                   = azurerm_resource_group.this.location
  resource_group_name        = azurerm_resource_group.this.name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  soft_delete_retention_days = 7

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id
    secret_permissions = ["Get", "List", "Set", "Delete", "Purge"]
  }

  tags = var.tags
}

resource "azurerm_key_vault_secret" "storage_conn_string" {
  name         = "storage-connection-string"
  value        = azurerm_storage_account.datalake.primary_connection_string
  key_vault_id = azurerm_key_vault.this.id
}

resource "azurerm_key_vault_secret" "eventhub_conn_string" {
  name         = "eventhub-connection-string"
  value        = azurerm_eventhub_authorization_rule.trades_send_listen.primary_connection_string
  key_vault_id = azurerm_key_vault.this.id
}

# 5. DATABRICKS WORKSPACE - equivalent to BigQuery
resource "azurerm_databricks_workspace" "this" {
  name                = "dbw-${var.project_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  sku                 = var.databricks_sku
  tags                = var.tags
}

# 6. SERVICE PRINCIPAL - equivalent to GCP service account JSON key
resource "azuread_application" "pipeline_sp" {
  display_name = "sp-${var.project_name}-pipeline"
}

resource "azuread_service_principal" "pipeline_sp" {
  client_id = azuread_application.pipeline_sp.client_id
}

resource "azuread_service_principal_password" "pipeline_sp" {
  service_principal_id = azuread_service_principal.pipeline_sp.id
}

resource "azurerm_role_assignment" "sp_storage_contributor" {
  scope                = azurerm_storage_account.datalake.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azuread_service_principal.pipeline_sp.object_id
}
