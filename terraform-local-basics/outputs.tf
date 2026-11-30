output "generated_config_path" {
  value       = local_file.app_config.filename
  description = "Path to the generated JSON config file"
}

output "generated_server_name" {
  value       = random_pet.server_name.id
  description = "Randomly generated server identifier"
}

output "config_sha256" {
  value       = local_file.app_config.content_sha256
  description = "SHA256 checksum of the generated config file"
}

