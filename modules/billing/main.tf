# Criação do projeto
resource "google_project" "sandbox" {
  name       = var.project_name
  project_id = var.project_id
}

# Ativar API de Billing no projeto
resource "google_project_service" "billing_api" {
  project = google_project.sandbox.project_id
  service = "cloudbilling.googleapis.com"
}

# Associar projeto à conta de billing
//resource "google_billing_project_info" "sandbox_billing" {
//  project         = google_project.sandbox.project_id
//  billing_account = var.billing_account_id
//}

# Criar uma Service Account para o projeto
resource "google_service_account" "app_sa" {
  account_id   = "app-service-account"
  display_name = "Service Account para aplicações"
  project      = google_project.sandbox.project_id
}

# Dar permissões de editor da conta do projeto à Service Account
resource "google_project_iam_member" "app_sa_editor" {
  project = google_project.sandbox.project_id
  role    = "roles/editor"
  member  = "serviceAccount:${google_service_account.app_sa.email}"
}

# Dar permissões de editor aos usuários listados
resource "google_project_iam_member" "users_editor" {
  for_each = toset(var.user_emails)
  project  = google_project.sandbox.project_id
  role     = "roles/editor"
  member   = "user:${each.key}"
}