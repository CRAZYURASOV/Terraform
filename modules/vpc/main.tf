resource "yandex_vpc_network" "this" {
  name = var.network_name
}

resource "yandex_vpc_gateway" "nat_gateway" {
  name = "tf-nat-gateway"

  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "private_route_table" {
  name       = "tf-private-route-table"
  network_id = yandex_vpc_network.this.id

  static_route {
    destination_prefix = "0.0.0.0/0"  # внешний трафик из private subnet отправляется через nat
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_vpc_subnet" "public" {
  name           = var.public_subnet_name
  zone           = var.zone
  network_id     = yandex_vpc_network.this.id
  v4_cidr_blocks = [var.public_cidr] # писок IPv4-диапазонов, которыми будет пользоваться публичная подсеть
}

resource "yandex_vpc_subnet" "private" {
  name           = var.private_subnet_name
  zone           = var.zone
  network_id     = yandex_vpc_network.this.id
  v4_cidr_blocks = [var.private_cidr]
  route_table_id = yandex_vpc_route_table.private_route_table.id
}