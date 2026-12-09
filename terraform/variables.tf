variable "subscription_id" {
  description = "ID de la suscripcion de Azure"
  type        = string
}

variable "location" {
  description = "Region de Azure"
  type        = string
  default     = "centralus"
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
  default     = "gr-ucb-formula1"
}

variable "storage_account_name" {
  description = "Nombre unico del Storage Account"
  type        = string
}

variable "sql_server_name" {
  description = "Nombre unico del servidor Azure SQL"
  type        = string
}

variable "sql_database_name" {
  description = "Nombre de la base de datos"
  type        = string
  default     = "dw_formula_1"
}

variable "sql_admin_user" {
  description = "Usuario administrador del servidor SQL"
  type        = string
}

variable "sql_admin_password" {
  description = "Password del servidor SQL"
  type        = string
  sensitive   = true
}

variable "local_ip" {
  description = "Direccion IP publica de nuestra computadora"
  type        = string
}

variable "data_factory_name" {
  description = "Nombre unico de Azure Data Factory"
  type        = string
}