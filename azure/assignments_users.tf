resource "azurerm_pim_eligible_role_assignment" "privileged_role_1_users" {
  for_each           = toset(var.role_assignments.privileged_role_1.users)
  principal_id       = data.azuread_user.user_details[each.value].object_id
  role_definition_id = azurerm_role_definition.privileged_role_1.role_definition_resource_id
  scope              = data.azurerm_subscription.subscription.id
  schedule {
    start_date_time = time_static.pim_start_time.rfc3339
    expiration {
      duration_days = 90
    }
  }
}

resource "azurerm_pim_eligible_role_assignment" "privileged_role_2_users" {
  for_each           = toset(var.role_assignments.privileged_role_2.users)
  principal_id       = data.azuread_user.user_details[each.value].object_id
  role_definition_id = azurerm_role_definition.privileged_role_2.role_definition_resource_id
  scope              = data.azurerm_subscription.subscription.id
  schedule {
    start_date_time = time_static.pim_start_time.rfc3339
    expiration {
      duration_days = 90
    }
  }
}

# Reader Role assignment for external eligible users
resource "azurerm_pim_eligible_role_assignment" "reader_1_users" {
  for_each           = toset(var.role_assignments.reader_1.users)
  principal_id       = data.azuread_user.user_details[each.value].object_id
  role_definition_id = azurerm_role_definition.reader_1.role_definition_resource_id
  scope              = data.azurerm_subscription.subscription.id
  schedule {
    start_date_time = time_static.pim_start_time.rfc3339
    expiration {
      duration_days = 90
    }
  }
}

# Reader Role assignment for Internal users
resource "azurerm_role_assignment" "reader_2_users" {
  for_each           = toset(var.role_assignments.reader_2.users)
  principal_id       = data.azuread_user.user_details[each.value].object_id
  role_definition_id = azurerm_role_definition.reader_2.role_definition_resource_id
  scope              = data.azurerm_subscription.subscription.id
}
