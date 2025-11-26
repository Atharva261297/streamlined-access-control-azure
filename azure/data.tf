data "azurerm_subscription" "subscription" {
  subscription_id = var.subscription
}

data "azuread_user" "user_details" {
  for_each            = local.users
  user_principal_name = each.value
}

data "azuread_group" "group_details" {
  for_each     = local.groups
  display_name = each.value
}

data "azuread_group" "approver_group_details" {
  display_name = var.approvers_group
}
