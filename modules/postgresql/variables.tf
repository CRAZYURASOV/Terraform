variable "network_id" {
  type = string
}

variable "private_subnet_id" {
  type = string
}

variable "zone" {
  type = string
}

variable "pg_sg_id" {
  type = string
}

variable "pg_password" {
  type      = string
  sensitive = true
}

variable "db_name" {
  type    = string
  default = "main_bd"
}

variable "db_user" {
  type    = string
  default = "user"
}