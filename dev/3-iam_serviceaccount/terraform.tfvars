project_id = "proptuity-webapp-dev"

service_account_name = "jenkins-gke-sa"
service_account_display_name = "Jenkins and GKE Service Account"

iam_bindings = {
  "roles/iam.serviceAccountUser" = [
    "serviceAccount:jenkins-gke-sa@proptuity-webapp-dev.iam.gserviceaccount.com"
  ]
}
