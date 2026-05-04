output "bastion_public_ip" {
  description = "Public IP of bastion host"
  value       = module.compute.bastion_public_ip
}

output "bastion_internal_ip" {
  description = "Internal IP of bastion host"
  value       = module.compute.bastion_internal_ip
}

output "private_server_internal_ip" {
  description = "Internal IP of private server"
  value       = module.compute.private_server_internal_ip
}

output "postgresql_cluster_id" {
  description = "PostgreSQL cluster ID"
  value       = module.postgresql.cluster_id
}


output "postgresql_db_name" {
  description = "PostgreSQL database name"
  value       = module.postgresql.db_name
}

output "postgresql_user" {
  description = "PostgreSQL user"
  value       = module.postgresql.db_user
}