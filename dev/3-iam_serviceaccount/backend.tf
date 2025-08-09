terraform {
  backend "gcs" {
    bucket = "proptuity-terraform-state"
    prefix = "dev/iam_serviceaccount"
  }
}
