variable "cloud_id" {
  type        = string
}

variable "folder_id" {
  type        = string
}

variable "service_account_key_file" {
  type        = string
  default     = "./key.json"
}

variable "zone" {
  type        = string
  default     = "ru-central1-b"
}

variable "ssh_public_key_path" {
  description = "Путь к ключу"
  type        = string
}

variable "vm_user" {
 
  type        = string
  default     = "ubuntu"
}

variable "ssh_access" {
  description = "Объект с именем правила SSH и разрешённым IP в формате CIDR"
  type = object({
    rule_name = string
    ip        = string
  })
}

variable "pg_password" {
  type = string
}