resource "google_sql_database_instance" "mysql" {
  name             = "mentoria-mysql"
  database_version = "MYSQL_8_0"
  region           = var.region

  settings {
    tier = "db-f1-micro"

    availability_type = "ZONAL"

    backup_configuration {
      enabled = false
    }

    ip_configuration {
      ipv4_enabled = true
      ssl_mode     = "ALLOW_UNENCRYPTED_AND_ENCRYPTED"
    }
  }

  deletion_protection = false
}

resource "google_sql_database" "app_db" {
  name     = "appdb"
  instance = google_sql_database_instance.mysql.name
}

resource "google_sql_user" "app_user" {
  name     = "appuser"
  instance = google_sql_database_instance.mysql.name
  password = "Mentoria123!" # TODO: Ideal é usar Secret Manager
}
