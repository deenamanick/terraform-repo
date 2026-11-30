variable "service_name" {
  type        = string
  description = "Base name for the containerized service"
}

variable "environment" {
  type        = string
  description = "Environment name (e.g. dev, staging, prod)"
}

variable "image_id" {
  type        = string
  description = "Docker image ID passed from the root module"
}

variable "network_name" {
  type        = string
  description = "Docker network name to attach the container to"
}

variable "internal_port" {
  type        = number
  description = "Container internal port"
  default     = 80
}

variable "external_port" {
  type        = number
  description = "Host port exposed for this environment"
}

