output "vpc_name" {
  description = "Name of the VPC"
  value       = module.network.network_name
}

output "vpc_self_link" {
  description = "Self link of the VPC"
  value       = module.network.network_self_link
}

output "subnet_names" {
  description = "List of created subnets"
  value       = module.network.subnets_names
}

output "subnet_ips" {
  description = "Subnet CIDR ranges"
  value       = module.network.subnets_ips
}

output "nat_gateway_name" {
  description = "Name of the Cloud NAT gateway"
  value       = google_compute_router_nat.nat_gw.name
}

output "nat_gateway_region" {
  description = "Region of the NAT gateway"
  value       = google_compute_router_nat.nat_gw.region
}
