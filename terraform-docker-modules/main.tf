resource "docker_network" "shared" {
  name = "modules-lab-net"
}

resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = false
}

# Call the reusable web_service module for three environments
module "dev_web" {
  source = "./modules/web_service"

  service_name  = "web"
  environment   = "dev"
  image_id      = docker_image.nginx.image_id
  network_name  = docker_network.shared.name
  external_port = 8301
}

module "staging_web" {
  source = "./modules/web_service"

  service_name  = "web"
  environment   = "staging"
  image_id      = docker_image.nginx.image_id
  network_name  = docker_network.shared.name
  external_port = 8302
}

module "prod_web" {
  source = "./modules/web_service"

  service_name  = "web"
  environment   = "prod"
  image_id      = docker_image.nginx.image_id
  network_name  = docker_network.shared.name
  external_port = 8303
}

