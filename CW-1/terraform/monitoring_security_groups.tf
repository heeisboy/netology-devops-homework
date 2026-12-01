resource "yandex_vpc_security_group" "prometheus" {
  name       = "sg-prometheus"
  network_id = yandex_vpc_network.netology.id

  ingress {
    protocol          = "TCP"
    port              = 22
    security_group_id = yandex_vpc_security_group.bastion.id
  }

  ingress {
    protocol          = "TCP"
    port              = 9090
    security_group_id = yandex_vpc_security_group.grafana.id
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "grafana" {
  name       = "sg-grafana"
  network_id = yandex_vpc_network.netology.id

  ingress {
    protocol       = "TCP"
    port           = 3000
    v4_cidr_blocks = [var.bastion_source_cidr]
  }

  ingress {
    protocol          = "TCP"
    port              = 22
    security_group_id = yandex_vpc_security_group.bastion.id
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}