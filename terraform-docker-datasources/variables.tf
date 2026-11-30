variable "docker_host" {
  type        = string
  description = "Docker daemon socket"
  default     = "unix:///var/run/docker.sock"
}

variable "image_name" {
  type        = string
  description = "Docker image name to look up via docker_registry_image data source"
  default     = "nginx:alpine"
}

variable "container_name" {
  type        = string
  description = "Name of the Docker container"
  default     = "datasource-web-demo"
}

variable "external_port" {
  type        = number
  description = "Host port mapped to container port 80"
  default     = 8201
}

