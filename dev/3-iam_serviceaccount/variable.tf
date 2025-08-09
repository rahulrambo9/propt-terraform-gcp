variable "project_id" {
  type        = string
  description = "The GCP project ID"
}

variable "region" {
  type        = string
  description = "GCP region (required by provider block)"
  default     = "us-central1"
}

variable "service_account_name" {
  type        = string
  description = "Name of the service account (without domain)"
}

variable "service_account_display_name" {
  type        = string
  description = "Human-readable name for the service account"
}

variable "iam_bindings" {
  type = map(list(string))
  description = "IAM bindings to assign roles to service accounts"
}
