resource "yandex_alb_backend_group" "webservers" {
  name = "webservers-backend-group"

  http_backend {
    name             = "webservers-http"
    weight           = 1
    port             = 80
    target_group_ids = [yandex_alb_target_group.webservers.id]

    healthcheck {
      timeout          = "2s"
      interval         = "5s"
      healthcheck_port = 80

      http_healthcheck {
        path = "/"
      }
    }
  }
}