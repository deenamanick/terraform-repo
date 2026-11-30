# -----------------------------------------------------------------------------
# Terraform Docker Jenkins Lab
# Provisions Jenkins (JDK 17) as a Docker container with persistent storage,
# dedicated network, collision-free random defaults, and lifecycle replacement.
# -----------------------------------------------------------------------------

resource "random_string" "name_suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "random_integer" "host_port" {
  min = 8080
  max = 8999
}

locals {
  effective_container_name = coalesce(var.container_name, "jenkins-${random_string.name_suffix.result}")
  effective_external_port  = coalesce(var.external_port, random_integer.host_port.result)
}

resource "docker_network" "jenkins_net" {
  name = var.network_name
}

resource "docker_volume" "jenkins_home" {
  name = var.volume_name
}

resource "docker_image" "jenkins" {
  name         = var.image
  keep_locally = var.keep_image_locally

  build {
    context    = "${path.module}/jenkins"
    dockerfile = "Dockerfile"
  }

  triggers = {
    dockerfile = filesha256("${path.module}/jenkins/Dockerfile")
  }
}

resource "docker_container" "jenkins" {
  name     = local.effective_container_name
  image    = docker_image.jenkins.image_id
  must_run = true
  restart  = "unless-stopped"

  networks_advanced {
    name = docker_network.jenkins_net.name
  }

  volumes {
    volume_name    = docker_volume.jenkins_home.name
    container_path = "/var/jenkins_home"
  }

  ports {
    internal = var.internal_port
    external = local.effective_external_port
  }

  ports {
    internal = 50000
    external = var.agent_port
  }

  lifecycle {
    replace_triggered_by  = [docker_image.jenkins]
    create_before_destroy = false
  }
}

