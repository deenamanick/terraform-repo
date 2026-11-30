variable "docker_host" {
  type        = string
  description = "Docker daemon socket"
  default     = "unix:///var/run/docker.sock"
}

variable "container_name" {
  type        = string
  description = "Name of the SSH-enabled target container"
  default     = "terraform-ssh-target"
}

variable "ssh_port" {
  type        = number
  description = "Host port mapped to container SSH port 22"
  default     = 2222
}

