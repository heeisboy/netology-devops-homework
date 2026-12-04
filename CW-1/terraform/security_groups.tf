# Security GRoup: Bastion

resource "yandex_vpc_security_group" "bastion" {
  name        = "sg-bastion"
  description = "SSH access to Bastion from my IP"
  network_id  = yandex_vpc_network.netology.id

  ingress {
    description    = "SSH from my external IP"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = [var.bastion_source_cidr]
  }

  egress {
    description    = "Allow all outgoing traffic"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# Security Group: ALB

resource "yandex_vpc_security_group" "alb" {
  name        = "sg-alb"
  description = "Security group for Application Load Balancer"
  network_id  = yandex_vpc_network.netology.id

  ingress {
    description    = "HTTP from Internet"
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description    = "HTTP to private Web subnets"
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["10.10.20.0/24", "10.10.21.0/24"]
  }

  egress {
    description       = "Health checks"
    protocol          = "TCP"
    port              = 80
    predefined_target = "loadbalancer_healthchecks"
  }
}

# Security Group: Web servers

resource "yandex_vpc_security_group" "web" {
  name        = "sg-web"
  description = "Security group for private Web servers"
  network_id  = yandex_vpc_network.netology.id

  ingress {
    description       = "HTTP from ALB"
    protocol          = "TCP"
    port              = 80
    security_group_id = yandex_vpc_security_group.alb.id
  }

  ingress {
    description       = "SSH from Bastion"
    protocol          = "TCP"
    port              = 22
    security_group_id = yandex_vpc_security_group.bastion.id
  }

  ingress {
    description       = "Health checks from Load Balancer"
    protocol          = "TCP"
    port              = 80
    predefined_target = "loadbalancer_healthchecks"
  }

  ingress {
    protocol          = "TCP"
    port              = 9100
    security_group_id = yandex_vpc_security_group.prometheus.id
  }

  ingress {
    protocol          = "TCP"
    port              = 4040
    security_group_id = yandex_vpc_security_group.prometheus.id
  }

  egress {
    description    = "Allow all outgoing traffic"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}