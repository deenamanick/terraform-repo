variable "docker_host" {
  type        = string
  description = "Docker daemon socket"
  default     = "unix:///var/run/docker.sock"
}

variable "environments" {
  type        = map(number)
  description = "Map of environment name to external host port (used with for_each)"
  default = {
    dev     = 8101
    test    = 8102
    staging = 8103
  }
}

variable "worker_count" {
  type        = number
  description = "Number of worker containers to create (used with count)"
  default     = 2
}

variable "is_dev" {
  type        = bool
  description = "Toggle used to demonstrate conditional expressions"
  default     = true
}

