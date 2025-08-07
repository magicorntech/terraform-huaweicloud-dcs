resource "random_password" "auth" {
  count            = var.encryption ? 1 : 0
  length           = 32
  special          = true
  min_upper        = 4
  min_lower        = 4
  min_numeric      = 4
  min_special      = 4
  override_special = "!#&*()-_=+{}.<>"
}

locals {  
  default_tags = {
    Name        = "${var.tenant}-${var.name}-redis-${var.redis_name}-${var.environment}"
    Tenant      = var.tenant
    Project     = var.name
    Environment = var.environment
    Maintainer  = "Magicorn"
    Terraform   = "yes"
  }
  
  all_tags = merge(local.default_tags)
}