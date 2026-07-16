terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "crypterraformstate001"
    container_name        = "tfstate"
    key                    = "crypto-platform.tfstate"
  }
}
