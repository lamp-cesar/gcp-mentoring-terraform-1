variable "project_id" {
  description = "ID do projeto GCP que será criado"
  type        = string
}

variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "billing_account_id" {
  description = "ID da conta de billing"
  type        = string
}

variable "user_emails" {
  description = "Lista de emails de usuários que receberão permissões"
  type        = list(string)
  default     = ["luimassapontes@gmail.com"]
}