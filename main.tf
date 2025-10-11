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

#Apenas Para a Aula
module "billing" {
  source             = "./modules/billing"
  project_id = "gcp-mentoring-sandbox-001"
  project_name = "sandbox-aula"
  billing_account_id = var.billing_account_id
  user_emails = ["luimassapontes@gmail.com", "lamp@cesar.org.br"]
}
