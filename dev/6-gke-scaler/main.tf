provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_storage_bucket" "function_bucket" {
  name     = "${var.project_id}-function-code"
  location = var.region
  force_destroy = true
}

resource "google_storage_bucket_object" "scale_up_zip" {
  name   = "scale_up.zip"
  bucket = google_storage_bucket.function_bucket.name
  source = data.archive_file.scale_up.output_path
}

resource "google_storage_bucket_object" "scale_down_zip" {
  name   = "scale_down.zip"
  bucket = google_storage_bucket.function_bucket.name
  source = data.archive_file.scale_down.output_path
}

data "archive_file" "scale_up" {
  type        = "zip"
  source_dir  = "${path.module}/scaler_up"
  output_path = "${path.module}/scaler_up.zip"
}

data "archive_file" "scale_down" {
  type        = "zip"
  source_dir  = "${path.module}/scaler_down"
  output_path = "${path.module}/scaler_down.zip"
}

resource "google_cloudfunctions_function" "scale_up" {
  name        = "gke-scale-up"
  runtime     = "python310"
  source_archive_bucket = google_storage_bucket.function_bucket.name
  source_archive_object = google_storage_bucket_object.scale_up_zip.name
  entry_point = "scale_gke_node_pool"
  trigger_http = true
  available_memory_mb = 128

  environment_variables = {
    PROJECT_ID   = var.project_id
    LOCATION     = var.location
    CLUSTER_ID   = var.cluster_id
    NODE_POOL_ID = var.node_pool_id
    TARGET_SIZE  = 1
  }
}

resource "google_cloudfunctions_function" "scale_down" {
  name        = "gke-scale-down"
  runtime     = "python310"
  source_archive_bucket = google_storage_bucket.function_bucket.name
  source_archive_object = google_storage_bucket_object.scale_down_zip.name
  entry_point = "scale_gke_node_pool"
  trigger_http = true
  available_memory_mb = 128

  environment_variables = {
    PROJECT_ID   = var.project_id
    LOCATION     = var.location
    CLUSTER_ID   = var.cluster_id
    NODE_POOL_ID = var.node_pool_id
    TARGET_SIZE  = 0
  }
}

resource "google_cloud_scheduler_job" "scale_up_job" {
  name     = "gke-scale-up-job"
  schedule = "0 8 * * *" # 8AM IST
  time_zone = "Asia/Kolkata"

  http_target {
    http_method = "GET"
    uri         = google_cloudfunctions_function.scale_up.https_trigger_url
  }
}

resource "google_cloud_scheduler_job" "scale_down_job" {
  name     = "gke-scale-down-job"
  schedule = "30 22 * * *" # 11PM IST (30min ahead to accommodate UTC)
  time_zone = "Asia/Kolkata"

  http_target {
    http_method = "GET"
    uri         = google_cloudfunctions_function.scale_down.https_trigger_url
  }
}
