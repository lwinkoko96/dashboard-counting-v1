# Outputs file
output "dashboard_app_url" {
  value = module.dashboard-instance.public_ip
}

output "dashboard_app_ip" {
  value = module.dashboard-instance.private_ip
}

output "dashboard_app_dns" {
  value = module.dashboard-instance.public_dns
}

output "instance_private_key" {
  description = "Private key for SSH access"
  value       = tls_private_key.dashboard.private_key_openssh
  sensitive   = true
}