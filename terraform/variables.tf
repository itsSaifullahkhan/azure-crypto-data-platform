variable "project_name" {
  type    = string
  default = "cryptoplat"
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "storage_account_name" {
  type    = string
  default = "cryptoplatlake001"
}

variable "eventhub_sku" {
  type    = string
  default = "Standard"
}

variable "eventhub_partition_count" {
  type    = number
  default = 2
}

variable "databricks_sku" {
  type    = string
  default = "standard"
}

variable "tags" {
  type = map(string)
  default = {
    project     = "crypto-financial-data-platform"
    managed_by  = "terraform"
    environment = "dev"
  }
}
