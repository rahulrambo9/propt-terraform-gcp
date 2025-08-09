output "jenkins_gke_service_account_email" {
  description = "Email of the shared service account for Jenkins and GKE"
  value       = google_service_account.shared_sa.email
}

output "jenkins_gke_service_account_name" {
  description = "Full name of the shared service account"
  value       = google_service_account.shared_sa.name
}
