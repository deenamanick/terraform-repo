output "jenkins_url" {
  value       = "http://${var.host_ip}:${local.effective_external_port}"
  description = "URL to access the Jenkins web UI"
}

output "container_id" {
  value       = docker_container.jenkins.id
  description = "ID of the running Jenkins container"
}

output "container_name" {
  value       = docker_container.jenkins.name
  description = "Name of the running Jenkins container"
}

output "image_used" {
  value       = docker_image.jenkins.name
  description = "Jenkins Docker image built and deployed"
}

output "network_name" {
  value       = docker_network.jenkins_net.name
  description = "Docker network attached to the Jenkins container"
}

output "jenkins_home_volume" {
  value       = docker_volume.jenkins_home.name
  description = "Persistent Docker volume storing /var/jenkins_home"
}

output "initial_password_command" {
  value       = "docker exec ${docker_container.jenkins.name} cat /var/jenkins_home/secrets/initialAdminPassword"
  description = "Command to retrieve the Jenkins initial admin password"
}

