# terraform-huaweicloud-dcs

Magicorn made Terraform Module for Huawei Cloud Provider
--
```
module "dcs" {
  source         = "magicorntech/dcs/huaweicloud"
  version        = "0.0.1"
  tenant         = var.tenant
  name           = var.name
  environment    = var.environment
  region         = var.region
  vpc_id         = module.vpc.vpc_id
  cidr_block     = module.vpc.cidr_block
  subnet_id      = module.vpc.db_subnet_ids[0]
  encryption     = false
  additional_ips = ["10.140.0.112/32"]

  # DCS Configuration
  redis_name     = "master"
  engine_version = "7.0"
  cache_mode     = "single"
  flavor         = "redis.single.xu1.large.1"
  az             = "a"
  capacity       = 1
  ssl_enable     = false
  maintain_begin = "02:00:00"
  maintain_end   = "03:00:00"

  # Redis Configuration
  parameters = {}
  # parameters = {
  #   "maxmemory-policy" = "volatile-lru"
  # }

  backup_policy = {
    backup_type = "manual"
    begin_at    = "00:00-01:00"
    period_type = "weekly"
    backup_at   = [1, 3, 5] # Monday, Wednesday, Friday
    save_days   = 7
  }
}

```