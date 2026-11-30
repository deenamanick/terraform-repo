terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

resource "docker_container" "service" {
  name     = "${var.service_name}-${var.environment}"
  image    = var.image_id
  must_run = true

  networks_advanced {
    name = var.network_name
  }

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  env = [
    "ENVIRONMENT=${var.environment}"
  ]
}

