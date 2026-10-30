# ==============================================================================
# AWS Free Account & Sandbox Compatible Ansible Setup
# Uses Default VPC and Subnet to bypass SCP ec2:CreateVpc restrictions.
# ==============================================================================

# 1. Adopt Default VPC
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

# 2. Adopt Default Subnet in Region AZ A
resource "aws_default_subnet" "default_az1" {
  availability_zone = "${var.region}a"
  tags = {
    Name = "Default Subnet ${var.region}a"
  }
}

# 3. Deploy Ansible Worker Nodes
resource "aws_instance" "worker" {
  count                  = var.worker_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.ansible-sg.id]
  subnet_id              = aws_default_subnet.default_az1.id
  user_data              = file("worker-user-data.sh")

  tags = {
    Name = "worker${count.index + 1}"
    Role = "worker"
  }
}

# 4. Deploy Ansible Master Node (injects worker private IPs dynamically)
resource "aws_instance" "master" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.ansible-sg.id]
  subnet_id              = aws_default_subnet.default_az1.id

  user_data = templatefile("master-user-data.sh.tpl", {
    worker_ips = aws_instance.worker[*].private_ip
  })

  depends_on = [aws_instance.worker]

  tags = {
    Name = "master"
    Role = "master"
  }
}
