# this is a example of defining a role management policy in Azure using Terraform

# Very short-lived privileged role with strict activation requirements
resource "azurerm_role_management_policy" "privilege_elevation_policy_privileged_role_1" {
  name               = "Privilege Elevation Policy - ${var.resource_suffix}"
  description        = "Policy to manage privilege elevation for eligible role assignments."
  role_definition_id = azurerm_role_definition.privileged_role_1.role_definition_resource_id
  scope              = data.azurerm_subscription.subscription.id

  eligible_assignment_rules {
    expiration_required = false
  }

  active_assignment_rules {
    expiration_required                = true
    maximum_duration                   = "P15D"
    require_justification              = true
    require_multifactor_authentication = true
  }

  activation_rules {
    require_justification              = true
    require_approval                   = true
    require_multifactor_authentication = true
    maximum_duration                   = "PT6H"
    approval_stage {
      primary_approver {
        object_id = data.azuread_group.approver_group_details.object_id
        type      = "Group"
      }
    }
  }

  notification_rules {
    eligible_activations {
      approver_notifications {
        default_recipients = true
        notification_level = "All"
      }
    }
  }
}

# Slightly longer-lived privileged role with standard activation requirements
resource "azurerm_role_management_policy" "privilege_elevation_policy_privileged_role_2" {
  name               = "Privilege Elevation Policy 2 - ${var.resource_suffix}"
  description        = "Policy to manage privilege elevation for eligible role assignments."
  role_definition_id = azurerm_role_definition.privileged_role_2.role_definition_resource_id
  scope              = data.azurerm_subscription.subscription.id

  eligible_assignment_rules {
    expiration_required = false
  }

  active_assignment_rules {
    expiration_required                = true
    maximum_duration                   = "P30D"
    require_justification              = true
    require_multifactor_authentication = true
  }

  activation_rules {
    require_justification              = true
    require_approval                   = true
    require_multifactor_authentication = true
    maximum_duration                   = "PT12H"
    approval_stage {
      primary_approver {
        object_id = data.azuread_group.approver_group_details.object_id
        type      = "Group"
      }
    }
  }

  notification_rules {
    eligible_activations {
      approver_notifications {
        default_recipients = true
        notification_level = "All"
      }
    }
  }
}

# Standard reader role with basic activation requirements
resource "azurerm_role_management_policy" "privilege_elevation_policy_reader_1" {
  name               = "Privilege Elevation Policy Reader 1 - ${var.resource_suffix}"
  description        = "Policy to manage privilege elevation for eligible role assignments."
  role_definition_id = azurerm_role_definition.reader_1.role_definition_resource_id
  scope              = data.azurerm_subscription.subscription.id

  eligible_assignment_rules {
    expiration_required = false
  }

  active_assignment_rules {
    expiration_required                = true
    maximum_duration                   = "P90D"
    require_justification              = true
    require_multifactor_authentication = false
  }

  activation_rules {
    require_justification              = true
    require_approval                   = false
    require_multifactor_authentication = false
    maximum_duration                   = "PT24H"
  }

}

