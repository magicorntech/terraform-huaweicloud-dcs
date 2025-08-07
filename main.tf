resource "huaweicloud_dcs_instance" "main" {
  name           = "${var.tenant}-${var.name}-redis-${var.redis_name}-${var.environment}"
  engine         = "Redis"
  engine_version = var.engine_version
  capacity       = var.capacity
  flavor         = var.flavor

  # Network settings
  vpc_id            = var.vpc_id
  subnet_id         = var.subnet_id
  ssl_enable        = var.ssl_enable

  # Availability zone settings
  availability_zones = ["${var.region}${var.az}"]

  # Authentication
  password = var.encryption ? random_password.auth[0].result : null

  # Maintenance window
  maintain_begin = var.maintain_begin
  maintain_end   = var.maintain_end

  # Backup policy
  dynamic "backup_policy" {
    for_each = var.backup_policy != null ? [var.backup_policy] : []
    content {
      backup_type = backup_policy.value.backup_type
      begin_at    = backup_policy.value.begin_at
      period_type = backup_policy.value.period_type
      backup_at   = backup_policy.value.backup_at
      save_days   = backup_policy.value.save_days
    }
  }

  # Whitelist
  whitelist_enable = true
  whitelists {
    group_name = "primary"
    ip_address = concat([var.cidr_block], var.additional_ips)
  }

  # Parameters
  dynamic "parameters" {
    for_each = {
      for idx, item in flatten([
        for key, value in var.parameters : {
          key   = key
          value = value
        }
      ]) : idx => item
    }
    
    content {
      id    = tostring(parameters.key + 1)  # Incrementing ID starting from 1
      name  = parameters.value.key
      value = parameters.value.value
    }
  }

  tags = local.all_tags
}
