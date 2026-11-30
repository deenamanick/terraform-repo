variable "docker_host" {
  type        = string
  description = "Docker daemon socket"
  default     = "unix:///var/run/docker.sock"
}

