# ---------------------------
# Terraform to schedule Jenkins VM
# ---------------------------

provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_cloudfunctions_function" "start_jenkins" {
  name        = "start-jenkins"
  runtime     = "python310"
  entry_point = "start_instance"
  region      = var.region
  source_archive_bucket = google_storage_bucket.function_source.name
  source_archive_object = google_storage_bucket_object.start_function.name
  trigger_http           = true
  available_memory_mb    = 128

  environment_variables = {
    PROJECT  = var.project_id
    ZONE     = var.zone
    INSTANCE = var.instance_name
  }
}

resource "google_cloudfunctions_function" "stop_jenkins" {
  name        = "stop-jenkins"
  runtime     = "python310"
  entry_point = "stop_instance"
  region      = var.region
  source_archive_bucket = google_storage_bucket.function_source.name
  source_archive_object = google_storage_bucket_object.stop_function.name
  trigger_http           = true
  available_memory_mb    = 128

  environment_variables = {
    PROJECT  = var.project_id
    ZONE     = var.zone
    INSTANCE = var.instance_name
  }
}

resource "google_storage_bucket" "function_source" {
  name     = "${var.project_id}-function-source"
  location = var.region
  force_destroy = true
}

resource "google_storage_bucket_object" "start_function" {
  name   = "start-jenkins.zip"
  bucket = google_storage_bucket.function_source.name
  source = "./start_function.zip"
}

resource "google_storage_bucket_object" "stop_function" {
  name   = "stop-jenkins.zip"
  bucket = google_storage_bucket.function_source.name
  source = "./stop_function.zip"
}

resource "google_cloud_scheduler_job" "start_jenkins_job" {
  name        = "start-jenkins-job"
  description = "Start Jenkins VM at 9am"
  schedule    = "40 12 * * *"
  time_zone   = "Asia/Kolkata"

  http_target {
    http_method = "GET"
    uri          = google_cloudfunctions_function.start_jenkins.https_trigger_url
  }
}

resource "google_cloud_scheduler_job" "stop_jenkins_job" {
  name        = "stop-jenkins-job"
  description = "Stop Jenkins VM at 11pm"
  schedule    = "47 23 * * *"
  time_zone   = "Asia/Kolkata"

  http_target {
    http_method = "GET"
    uri          = google_cloudfunctions_function.stop_jenkins.https_trigger_url
  }
}

resource "google_cloudfunctions_function_iam_member" "start_invoker" {
  project        = google_cloudfunctions_function.start_jenkins.project
  region         = google_cloudfunctions_function.start_jenkins.region
  cloud_function = google_cloudfunctions_function.start_jenkins.name
  role           = "roles/cloudfunctions.invoker"
  member         = "allUsers"
}

resource "google_cloudfunctions_function_iam_member" "stop_invoker" {
  project        = google_cloudfunctions_function.stop_jenkins.project
  region         = google_cloudfunctions_function.stop_jenkins.region
  cloud_function = google_cloudfunctions_function.stop_jenkins.name
  role           = "roles/cloudfunctions.invoker"
  member         = "allUsers"
}
