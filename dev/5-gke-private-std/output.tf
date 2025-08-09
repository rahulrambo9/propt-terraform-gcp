output "gke_cluster_name" {
  value = module.gke.name
}

output "gke_endpoint" {
  value = module.gke.endpoint
}

# output "client_certificate" {
#   value     = module.gke.master_auth.0.client_certificate
#   sensitive = true
# }
