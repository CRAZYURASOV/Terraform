resource "yandex_vpc_security_group" "bastion" {
  name       = "tf-bastion-sg"
  network_id = var.network_id

  ingress {
    protocol       = "TCP"
    description    = var.ssh_access.rule_name
    v4_cidr_blocks = [var.ssh_access.ip]
    port           = 22
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "private" {
  name       = "tf-private-server-sg"
  network_id = var.network_id

  ingress {
    protocol          = "TCP"
    description       = "ssh-from-bastion"
    security_group_id = yandex_vpc_security_group.bastion.id
    port              = 22
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "postgres" {
  name       = "tf-postgres-sg"
  network_id = var.network_id

  ingress {
    protocol          = "TCP"
    description       = "postgres-from-private-server"
    security_group_id = yandex_vpc_security_group.private.id
    port              = 6432
  }

  egress {
    protocol       = "ANY"
    description    = "allow-all-egress"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}