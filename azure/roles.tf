terraform {
  required_providers {
    time = {
      source  = "hashicorp/time"
      version = "0.13.1"
    }
  }
}
# Custom Role Definitions in Azure using Terraform.
# These are example custom roles and can be modified as needed.

# Can start and deallocate VMs, and read all resources in subscription
resource "azurerm_role_definition" "privileged_role_1" {
  name  = "Privileged Role 1 - ${var.resource_suffix}"
  description = "Description for Privileged Role 1."
  assignable_scopes = [
    data.azurerm_subscription.subscription.id
  ]
  scope = data.azurerm_subscription.subscription.id

  permissions {
    actions     = [
      "*/read",
      "Microsoft.Compute/virtualMachines/start/action",
      "Microsoft.Compute/virtualMachines/deallocate/action"
    ]
    data_actions = [
      "*/read"
    ]
  }
}

# Can join VNets, read storage account keys, and manage blobs in storage accounts
resource "azurerm_role_definition" "privileged_role_2" {
  name  = "Privileged Role 2 - ${var.resource_suffix}"
  description = "Description for Privileged Role 2."
  assignable_scopes = [
    data.azurerm_subscription.subscription.id
  ]
  scope = data.azurerm_subscription.subscription.id

  permissions {
    actions     = [
      "*/read",
      "Microsoft.Network/virtualNetworks/join/action",
      "Microsoft.Network/virtualNetworks/subnets/join/action",
      "Microsoft.Network/networkInterfaces/join/action",
      "Microsoft.Storage/storageAccounts/listKeys/action"
    ]
    data_actions = [
      "*/read",
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/write",
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/read",
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/delete"
    ]
  }
}

# Can read Secrets in Key Vaults and storage account blobs
resource "azurerm_role_definition" "reader_1" {
  name  = "Reader Role 1 - ${var.resource_suffix}"
  description = "Description for Reader Role 1."
  assignable_scopes = [
    data.azurerm_subscription.subscription.id
  ]
  scope = data.azurerm_subscription.subscription.id

  permissions {
    actions     = [
      "Microsoft.KeyVault/vaults/secrets/read",
      "Microsoft.Storage/storageAccounts/read",
      "Microsoft.Storage/storageAccounts/blobServices/read",
      "Microsoft.Storage/storageAccounts/blobServices/containers/read"
    ]
    data_actions = [
      "Microsoft.KeyVault/vaults/secrets/read",
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/read"
    ]
  }
}

# Can read storage account blobs and vms in subscription
resource "azurerm_role_definition" "reader_2" {
  name  = "Reader Role 2 - ${var.resource_suffix}"
  description = "Description for Reader Role 2."
  assignable_scopes = [
    data.azurerm_subscription.subscription.id
  ]
  scope = data.azurerm_subscription.subscription.id

  permissions {
    actions     = [
      "Microsoft.Compute/virtualMachines/read",
      "Microsoft.Storage/storageAccounts/read",
      "Microsoft.Storage/storageAccounts/blobServices/read",
      "Microsoft.Storage/storageAccounts/blobServices/containers/read"
    ]
    data_actions = [
      "Microsoft.Storage/storageAccounts/blobServices/containers/blobs/read"
    ]
  }
}

resource "time_static" "pim_start_time" {}