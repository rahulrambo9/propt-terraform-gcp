# Terraform setting block
terraform {
  required_version = ">= 1.12.0"
  required_providers {
    google = {
      source = "hashicorp/google"
      version = ">= 6.45.0"
    }
  }
}

provider "google" {
    project = "proptuity-webapp-dev" #PROJECT_ID
    region = "us-central1"
  
}