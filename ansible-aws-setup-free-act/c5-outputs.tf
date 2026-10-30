output "master_public_ip" {
  description = "Public IP of Ansible Master"
  value       = aws_instance.master.public_ip
}

output "master_private_ip" {
  description = "Private IP of Ansible Master"
  value       = aws_instance.master.private_ip
}

output "worker_public_ips" {
  description = "Public IPs of Ansible Workers"
  value       = aws_instance.worker[*].public_ip
}

output "worker_private_ips" {
  description = "Private IPs of Ansible Workers"
  value       = aws_instance.worker[*].private_ip
}

output "ssh_master_command" {
  description = "SSH Command to connect to Master (Password: ubuntu_password)"
  value       = "ssh ubuntu@${aws_instance.master.public_ip}"
}
