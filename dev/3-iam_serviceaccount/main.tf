provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_service_account" "shared_sa" {
  account_id   = var.service_account_name
  display_name = var.service_account_display_name
  project      = var.project_id
}

module "service_account_iam_bindings" {
  source  = "terraform-google-modules/iam/google//modules/service_accounts_iam"
  version = "~> 8.0"

  service_accounts = [google_service_account.shared_sa.email]
  project          = var.project_id
  mode             = "additive"
  bindings         = var.iam_bindings
}

resource "google_project_iam_member" "gke_admin" {
  project = var.project_id
  role    = "roles/container.admin"
  member  = "serviceAccount:${google_service_account.shared_sa.email}"
}

resource "google_project_iam_member" "artifact_writer" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${google_service_account.shared_sa.email}"
}
resource "google_project_iam_member" "gke_default_node_sa" {
  project = var.project_id
  role    = "roles/container.defaultNodeServiceAccount"
  member  = "serviceAccount:${google_service_account.shared_sa.email}"
}
