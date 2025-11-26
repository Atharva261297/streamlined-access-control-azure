variable "subscription" {
  type        = string
  description = "subscription ID to be used in the IAM setup"
}

variable "resource_suffix" {
  type        = string
  description = "Suffix to be added to resource names to ensure uniqueness"
}

variable "role_assignments" {
  type = object({
    privileged_role_1 = object({
      users        = list(string)
      groups       = list(string)
      applications = list(string)
    })
    privileged_role_2 = object({
      users        = list(string)
      groups       = list(string)
      applications = list(string)
    })
    reader_1 = object({
      users  = list(string)
      groups = list(string)
    })
    reader_2 = object({
      users  = list(string)
      groups = list(string)
    })
  })
  description = "IAM role assignments"
}

variable "approvers_group" {
  type        = string
  description = "Group Name of approvers for PIM role activations"
}
