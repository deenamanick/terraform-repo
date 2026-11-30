variable "app_name" {
  type        = string
  description = "Application name (string example)"
  default     = "devops-demo"
}

variable "environment" {
  type        = string
  description = "Deployment environment (string example)"
  default     = "development"
}

variable "app_port" {
  type        = number
  description = "Application port (number example)"
  default     = 8080
}

variable "enable_debug" {
  type        = bool
  description = "Enable debug logging (boolean example)"
  default     = true
}

variable "allowed_regions" {
  type        = list(string)
  description = "List of allowed regions (list example)"
  default     = ["ap-south-1", "us-east-1"]
}

variable "tags" {
  type        = map(string)
  description = "Resource metadata tags (map example)"
  default = {
    Owner   = "Student"
    Managed = "Terraform"
  }
}

