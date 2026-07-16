project_name             = "cryptoplat"
location                 = "eastus"
environment              = "dev"
storage_account_name     = "cryptoplatlake001"
eventhub_sku             = "Standard"
eventhub_partition_count = 2
databricks_sku           = "standard"

tags = {
  project     = "crypto-financial-data-platform"
  managed_by  = "terraform"
  environment = "dev"
}
