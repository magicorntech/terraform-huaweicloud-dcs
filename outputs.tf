output "instance_id" {
  description = "ID of the created Redis instance"
  value       = huaweicloud_dcs_instance.main.id
}

output "instance_name" {
  description = "Name of the created Redis instance"
  value       = huaweicloud_dcs_instance.main.name
}

output "domain_name" {
  description = "IP address of the Redis instance"
  value       = huaweicloud_dcs_instance.main.domain_name
}