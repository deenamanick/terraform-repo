resource "docker_network" "minio_net" {
  name = "terraform-minio-net"
}

resource "docker_volume" "minio_data" {
  name = "terraform-minio-data"
}

resource "docker_image" "minio" {
  name         = "minio/minio:latest"
  keep_locally = false
}

resource "docker_container" "minio" {
  name     = "terraform-minio"
  image    = docker_image.minio.image_id
  must_run = true
  command  = ["server", "/data", "--console-address", ":9001"]

  env = [
    "MINIO_ROOT_USER=${var.minio_user}",
    "MINIO_ROOT_PASSWORD=${var.minio_password}"
  ]

  networks_advanced {
    name = docker_network.minio_net.name
  }

  volumes {
    volume_name    = docker_volume.minio_data.name
    container_path = "/data"
  }

  ports {
    internal = 9000
    external = 9000
  }

  ports {
    internal = 9001
    external = 9001
  }
}

# Automatically create the "terraform-state" bucket in MinIO
resource "docker_image" "mc" {
  name         = "minio/mc:latest"
  keep_locally = false
}

resource "docker_container" "create_bucket" {
  name       = "terraform-minio-init"
  image      = docker_image.mc.image_id
  must_run   = false
  depends_on = [docker_container.minio]

  networks_advanced {
    name = docker_network.minio_net.name
  }

  entrypoint = ["/bin/sh", "-c"]
  command = [
    "sleep 3 && mc alias set local http://terraform-minio:9000 ${var.minio_user} ${var.minio_password} && mc mb -p local/${var.bucket_name}"
  ]
}

