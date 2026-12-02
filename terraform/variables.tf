variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project" {
  type    = string
  default = "parcial"
}

variable "github_repo" {
  type        = string
  description = "Repositorio en formato usuario/repositorio"
}

variable "github_branch" {
  type    = string
  default = "main"
}

variable "github_connection_arn" {
  type        = string
  default     = ""
  description = "ARN de una conexión GitHub ya autorizada. Si queda vacío, Terraform crea una (queda PENDING hasta autorizarla en la consola)."
}
