resource "yandex_mdb_postgresql_cluster" "this" {
  name                = "tf-postgresql"
  environment         = "PRESTABLE"
  network_id          = var.network_id
  security_group_ids  = [var.pg_sg_id]
  deletion_protection = false

  config {
    version = "15"

    resources {
      resource_preset_id = "s2.micro"
      disk_type_id       = "network-ssd"
      disk_size          = 16
    }
  }

  host {
    zone      = var.zone
    subnet_id = var.private_subnet_id
  }
}

resource "yandex_mdb_postgresql_user" "user" {
  cluster_id = yandex_mdb_postgresql_cluster.this.id
  name       = var.db_user
  password   = var.pg_password
}

resource "yandex_mdb_postgresql_database" "app" {
  cluster_id = yandex_mdb_postgresql_cluster.this.id
  name       = var.db_name
  owner      = yandex_mdb_postgresql_user.user.name
}