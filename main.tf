terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = "us-central1"
  zone    = "us-central1-a"
}

module "iam" {
  source      = "./modules/iam"
  project_id  = var.project_id
}

module "db" {
  source     = "./modules/db"
  project_id = var.project_id
  region     = "us-central1"
}
