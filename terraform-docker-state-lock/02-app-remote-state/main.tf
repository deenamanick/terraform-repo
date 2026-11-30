resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = false
}

resource "docker_container" "app" {
  name     = "remote-state-demo"
  image    = docker_image.nginx.image_id
  must_run = true

  ports {
    internal = 80
    external = 8401
  }
}

