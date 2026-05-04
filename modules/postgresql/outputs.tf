output "cluster_id" {
  value = yandex_mdb_postgresql_cluster.this.id
}

output "cluster_name" {
  value = yandex_mdb_postgresql_cluster.this.name
}

output "db_name" {
  value = yandex_mdb_postgresql_database.app.name
}

output "db_user" {
  value = yandex_mdb_postgresql_user.user.name
}