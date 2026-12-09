resource "aws_rds_instance_state" "rds_instance_states" {
  for_each = var.rds_instance_states

  identifier = each.value.identifier
  state      = each.value.state
  region     = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      update = timeouts.value.update
    }
  }
}

