output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "storage_account_name" {
  value = azurerm_storage_account.datalake.name
}

output "storage_account_primary_endpoint" {
  value = azurerm_storage_account.datalake.primary_dfs_endpoint
}

output "storage_account_connection_string" {
  value     = azurerm_storage_account.datalake.primary_connection_string
  sensitive = true
}

output "eventhub_namespace" {
  value = azurerm_eventhub_namespace.this.name
}

output "eventhub_name" {
  value = azurerm_eventhub.trades.name
}

output "eventhub_connection_string" {
  value     = azurerm_eventhub_authorization_rule.trades_send_listen.primary_connection_string
  sensitive = true
}

output "databricks_workspace_url" {
  value = azurerm_databricks_workspace.this.workspace_url
}

output "databricks_sql_http_path" {
  value = databricks_sql_endpoint.this.odbc_params[0].path
}

output "key_vault_name" {
  value = azurerm_key_vault.this.name
}

output "service_principal_client_id" {
  value = azuread_application.pipeline_sp.client_id
}

output "service_principal_client_secret" {
  value     = azuread_service_principal_password.pipeline_sp.value
  sensitive = true
}
