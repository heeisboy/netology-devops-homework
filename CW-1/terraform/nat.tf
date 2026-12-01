# NAT Gateway

resource "yandex_vpc_gateway" "nat" {
  name = "netology-nat"

  shared_egress_gateway {}
}


# Route table

resource "yandex_vpc_route_table" "private" {
  name       = "private-route-table"
  network_id = yandex_vpc_network.netology.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat.id
  }
}