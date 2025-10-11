terraform {
  backend "gcs" {
    bucket = "tfstate-gcp-mentoring-sandbox-473219"
    prefix = "envs/sandbox"
  }
}