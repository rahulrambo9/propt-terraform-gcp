data "google_service_account" "jenkins_gke_sa" {
  account_id = "jenkins-gke-sa"
  project    = var.project_id
}


data "google_compute_subnetwork" "subnet" {
  name    = var.subnet_name
  region  = var.region
  project = var.project_id
}

# Optional if you want the primary network fetched too
data "google_compute_network" "vpc" {
  name    = var.network_name
  project = var.project_id
}