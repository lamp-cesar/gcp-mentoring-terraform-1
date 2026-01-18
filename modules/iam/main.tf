# Service Account Applicação Backend
resource "google_service_account" "backend" {
  account_id   = "backend"
  display_name = "Service Account para uso do nosso backend"
}

# Conceder permissões de Editor no projeto
resource "google_project_iam_member" "backend" {
  project = var.project_id
  role    = "roles/editor"  # Permite criar recursos gerais no projeto
  member  = "serviceAccount:${google_service_account.backend.email}"
}

# Adicionar usuário como Editor
resource "google_project_iam_member" "user_editor" {
  project = var.project_id
  role    = "roles/editor"
  member  = "user:lamp@cesar.org.br"
}

resource "google_project_iam_member" "user_editor_fff" {
  project = var.project_id
  role    = "roles/editor"
  member  = "user:fff@cesar.org.br"
}

resource "google_project_iam_member" "user_editor_cadu" {
  project = var.project_id
  role    = "roles/editor"
  member  = "user:cebms@cesar.org.br"
}