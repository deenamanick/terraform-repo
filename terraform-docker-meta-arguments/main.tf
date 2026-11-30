locals {
  # Built-in functions: length(), join(), upper()
  env_list      = keys(var.environments)
  env_count     = length(local.env_list)
  env_summary   = join(", ", [for e in local.env_list : upper(e)])
  worker_prefix = var.is_dev ? "dev-worker" : "prod-worker"
}

resource "docker_network" "meta_net" {
  name = "meta-arguments-net"
}

resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = false
}

# 1. for_each: Create one custom index.html per environment
resource "local_file" "env_pages" {
  for_each = var.environments

  filename = "${path.module}/generated/${each.key}/index.html"
  content  = "<h1>Environment: ${upper(each.key)} (port ${each.value})</h1>"
}

# 2. for_each + depends_on + lifecycle: Deploy one Nginx container per environment
resource "docker_container" "env_web" {
  for_each = var.environments

  name     = "web-${each.key}"
  image    = docker_image.nginx.image_id
  must_run = true

  networks_advanced {
    name = docker_network.meta_net.name
  }

  ports {
    internal = 80
    external = each.value
  }

  volumes {
    host_path      = abspath(local_file.env_pages[each.key].filename)
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }

  depends_on = [
    docker_network.meta_net,
    local_file.env_pages
  ]

  lifecycle {
    create_before_destroy = false
  }
}

# 3. count + conditional expression: Deploy N lightweight worker containers
resource "docker_container" "workers" {
  count = var.worker_count

  name    = "${local.worker_prefix}-${count.index + 1}"
  image   = docker_image.nginx.image_id
  command = ["sleep", "3600"]

  networks_advanced {
    name = docker_network.meta_net.name
  }
}

