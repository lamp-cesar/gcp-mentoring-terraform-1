terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "gcp-mentoring-sandbox-473219"
  region  = "us-central1"
  zone    = "us-central1-a"
}

resource "google_storage_bucket" "demo_bucket" {
  name          = "meu-demo-bucket-123456"
  location      = "US"
  force_destroy = true
}
