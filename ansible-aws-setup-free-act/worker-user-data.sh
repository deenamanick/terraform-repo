#!/bin/bash

# Install Ansible and dependencies on worker nodes
sudo amazon-linux-extras enable epel -y
sudo yum install epel-release -y
sudo yum install -y ansible sshpass chpasswd

# Create ubuntu user and set password on all nodes
PASSWORD='ubuntu_password'
sudo useradd -m -s /bin/bash ubuntu
echo "ubuntu:$PASSWORD" | sudo chpasswd
sudo usermod -aG wheel ubuntu
echo "ubuntu ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/90-cloud-init-users-ubuntu

sed -i 's/^#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
sudo systemctl restart sshd

echo "Worker setup complete!"
