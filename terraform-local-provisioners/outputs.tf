output "ssh_target_container" {
  value       = docker_container.remote_host.name
  description = "Name of the SSH-enabled container"
}

output "verify_remote_command" {
  value       = "docker exec ${docker_container.remote_host.name} cat /tmp/app.conf"
  description = "Command to verify the file and remote-exec provisioners ran"
}

