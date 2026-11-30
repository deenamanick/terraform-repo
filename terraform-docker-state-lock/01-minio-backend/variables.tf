variable "docker_host" {
  type        = string
  description = "Docker daemon socket"
  default     = "unix:///var/run/docker.sock"
}

variable "minio_user" {
  type        = string
  description = "MinIO root username (acts as AWS_ACCESS_KEY_ID)"
  default     = "minioadmin"
}

variable "minio_password" {
  type        = string
  description = "MinIO root password (acts as AWS_SECRET_ACCESS_KEY)"
  default     = "minioadmin"
  sensitive   = true
}

variable "bucket_name" {
  type        = string
  description = "Bucket name to store Terraform remote state"
  default     = "terraform-state"
}

