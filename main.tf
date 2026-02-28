# Configure the Terraform runtime requirements.
terraform {
  required_version = ">= 1.1.0"

  required_providers {
    # Azure Resource Manager provider and version
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0.2"
    }
    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = "2.3.3"
    }
  }
}

# Define providers and their config params
provider "azurerm" {
  # Leave the features block empty to accept all defaults
  features {}
}

provider "cloudinit" {
  # Configuration options
}

############################
# 4.1 Variables
############################
variable "labelPrefix" {
  type        = string
  description = "Prefix used for all resource names."
}

variable "region" {
  type        = string
  description = "Azure region for all resources."
  default     = "canadacentral"
}

variable "admin_username" {
  type        = string
  description = "Admin username for the VM."
  default     = "azureadmin"
}
############################
# 4.2 Resource Group
############################
resource "azurerm_resource_group" "rg" {
  name     = "${var.labelPrefix}-A05-RG"
  location = var.region
}