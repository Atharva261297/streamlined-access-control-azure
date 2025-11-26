locals {
  users = toset(concat(
    var.role_assignments.bifrost-platform-admin.users,
    var.role_assignments.bifrost-platform-contributor.users,
    var.role_assignments.bifrost-subscription-reader.users,
    var.role_assignments.bifrost-storage-contributor.users,
    var.role_assignments.bifrost-storage-reader.users,
  ))

  groups = toset(concat(
    var.role_assignments.bifrost-platform-admin.groups,
    var.role_assignments.bifrost-platform-contributor.groups,
    var.role_assignments.bifrost-subscription-reader.groups,
    var.role_assignments.bifrost-storage-contributor.groups,
    var.role_assignments.bifrost-storage-reader.groups,
  ))
}
