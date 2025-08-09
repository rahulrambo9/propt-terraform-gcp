terraform {
  backend "gcs" {
    bucket = "proptuity-terraform-state"
    prefix = "dev/network"
  }
}
