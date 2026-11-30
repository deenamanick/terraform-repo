# Ephemeral SSH keypair for remote-exec and file provisioners
resource "tls_private_key" "ssh" {
  algorithm = "ED25519"
}

resource "docker_image" "ssh_target" {
  name         = "terraform-ssh-target:latest"
  keep_locally = false

  build {
    context    = "${path.module}/ssh-target"
    dockerfile = "Dockerfile"
  }

  triggers = {
    dockerfile = filesha256("${path.module}/ssh-target/Dockerfile")
  }
}

# Local Docker container acting as our "remote" SSH server
resource "docker_container" "remote_host" {
  name     = var.container_name
  image    = docker_image.ssh_target.image_id
  must_run = true

  ports {
    internal = 22
    external = var.ssh_port
  }

  # Inject the generated public key into /root/.ssh/authorized_keys
  upload {
    content = tls_private_key.ssh.public_key_openssh
    file    = "/root/.ssh/authorized_keys"
  }

  # 1. local-exec: runs on your local machine
  provisioner "local-exec" {
    command = "echo '[local-exec] Container ${self.name} started on SSH port ${var.ssh_port}' >> ${path.module}/provisioner.log"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "echo '[local-exec destroy] Container ${self.name} destroyed' >> ${path.module}/provisioner.log"
  }
}

# 2. file & remote-exec: copy app.conf and execute commands inside the container via SSH
resource "terraform_data" "remote_setup" {
  depends_on = [docker_container.remote_host]

  triggers_replace = [
    docker_container.remote_host.id,
    filesha256("${path.module}/files/app.conf")
  ]

  connection {
    type        = "ssh"
    host        = "127.0.0.1"
    port        = var.ssh_port
    user        = "root"
    private_key = tls_private_key.ssh.private_key_pem
    timeout     = "30s"
  }

  provisioner "file" {
    source      = "${path.module}/files/app.conf"
    destination = "/tmp/app.conf"
  }

  provisioner "remote-exec" {
    inline = [
      "echo '[remote-exec] Verifying uploaded file:'",
      "cat /tmp/app.conf",
      "hostname > /tmp/provisioned_by_terraform.txt"
    ]
  }
}

