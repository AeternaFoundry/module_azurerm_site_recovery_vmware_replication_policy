resource "azurerm_site_recovery_vmware_replication_policy" "site_recovery_vmware_replication_policies" {
  for_each = var.site_recovery_vmware_replication_policies

  application_consistent_snapshot_frequency_in_minutes = each.value.application_consistent_snapshot_frequency_in_minutes
  name                                                 = each.value.name
  recovery_point_retention_in_minutes                  = each.value.recovery_point_retention_in_minutes
  recovery_vault_id                                    = each.value.recovery_vault_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

