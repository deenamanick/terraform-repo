output "container_name" {
  value       = docker_container.service.name
  description = "Name of the created container"
}

output "service_url" {
  value       = "http://127.0.0.1:${var.external_port}"
  description = "URL for this environment's service"
}

