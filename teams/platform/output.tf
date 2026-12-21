# IAM outputs
output "role_arns" {
  value = module.iam.role_arns
}

output "role_names" {
  value = module.iam.role_names
}

output "user_password" {
  value     = module.iam.user_password
  sensitive = true
}

# Network outputs
output "subnet_ids" {
  value = module.network.subnet_ids
}

output "security_group_ids" {
  value = module.network.security_group_ids
}