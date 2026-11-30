output "resolved_image_digest" {
  value       = data.docker_registry_image.nginx.sha256_digest
  description = "SHA256 digest resolved dynamically from Docker Hub"
}

output "bridge_network_id" {
  value       = data.docker_network.default_bridge.id
  description = "ID of the existing Docker bridge network queried via data source"
}

output "landing_page_sha256" {
  value       = data.local_file.landing_page.content_sha256
  description = "Checksum of site/index.html read via local_file data source"
}

output "app_url" {
  value       = "http://127.0.0.1:${var.external_port}"
  description = "URL to access the container"
}

