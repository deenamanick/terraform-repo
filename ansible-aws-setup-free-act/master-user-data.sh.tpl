#!/bin/bash

# Install required packages
sudo amazon-linux-extras enable epel -y
sleep 5
sudo yum install epel-release -y
sleep 5
sudo yum install -y ansible sshpass chpasswd

# Fetch instance metadata for private IP
PRIVATE_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
sudo hostnamectl set-hostname master.ansibledev.com
sudo cp /etc/hosts /etc/hosts.orig
echo "$PRIVATE_IP master.ansibledev.com master" | sudo tee -a /etc/hosts > /dev/null

%{ for idx, ip in worker_ips ~}
echo "${ip} worker${idx + 1}.ansibledev.com worker${idx + 1}" | sudo tee -a /etc/hosts > /dev/null
%{ endfor ~}

sed -i 's/^#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
sudo systemctl restart sshd

# Create ubuntu user and set password on all nodes
PASSWORD='ubuntu_password'  # Default lab password
sudo useradd -m -s /bin/bash ubuntu
echo "ubuntu:$PASSWORD" | sudo chpasswd
sudo usermod -aG wheel ubuntu
echo "ubuntu ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/90-cloud-init-users-ubuntu

# Generate SSH key for ubuntu user
sudo -u ubuntu bash -c 'ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa -N "" -q <<<y'

# Create inventory file with dynamic worker IPs
sudo -u ubuntu mkdir -p /home/ubuntu/plays
sudo -u ubuntu tee /home/ubuntu/plays/inventory.ini > /dev/null <<EOF
[workers]
%{ for idx, ip in worker_ips ~}
worker${idx + 1}.ansibledev.com ansible_host=${ip} ansible_user=ubuntu
%{ endfor ~}

[dev]
worker1.ansibledev.com
EOF

sudo -u ubuntu tee /home/ubuntu/plays/ansible.cfg > /dev/null <<EOF
[defaults]
inventory = ./inventory.ini
remote_user = ubuntu
host_key_checking = False
deprecation_warnings = False
interpreter_python = auto_silent

[privilege_escalation]
become = true
become_method = sudo
become_user = root
become_ack_pass = false
EOF

# Wait for worker cloud-init to finish before copying SSH keys
sleep 20

# Copy SSH key to worker nodes dynamically
%{ for idx, ip in worker_ips ~}
sudo -u ubuntu sshpass -p "$PASSWORD" ssh-copy-id -o StrictHostKeyChecking=no -i /home/ubuntu/.ssh/id_rsa.pub ubuntu@${ip}
%{ endfor ~}

echo "Master setup complete!"
