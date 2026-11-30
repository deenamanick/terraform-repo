# 1. Read an existing local file (without creating/managing it)
data "local_file" "landing_page" {
  filename = "${path.module}/site/index.html"
}

# 2. Query the existing default Docker "bridge" network
data "docker_network" "default_bridge" {
  name = "bridge"
}

# 3. Query Docker Hub registry metadata for nginx:alpine (resolves SHA256 digest)
data "docker_registry_image" "nginx" {
  name = var.image_name
}

# 4. Pull the exact image digest discovered by the data source
resource "docker_image" "nginx" {
  name          = data.docker_registry_image.nginx.name
  pull_triggers = [data.docker_registry_image.nginx.sha256_digest]
  keep_locally  = false
}

# 5. Run a container attached to the existing bridge network, serving the local_file
resource "docker_container" "web" {
  name     = var.container_name
  image    = docker_image.nginx.image_id
  must_run = true

  networks_advanced {
    name = data.docker_network.default_bridge.name
  }

  ports {
    internal = 80
    external = var.external_port
  }

  volumes {
    host_path      = abspath(data.local_file.landing_page.filename)
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
}

