# Terraform Docker Jenkins Lab

Provisions a **Jenkins (LTS JDK 17)** server inside Docker using Terraform (`kreuzwerker/docker` + `hashicorp/random`), with an optional **Vagrant** VM workflow modeled after `devsecops-pipeline` and `terraform-docker-lab`.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.5.0`
- [Docker](https://docs.docker.com/get-docker/) (local or inside the Vagrant VM)
- *(Optional)* [Vagrant](https://developer.hashicorp.com/vagrant/downloads) + VirtualBox if running inside a VM

## Files

| File | Purpose |
| :--- | :--- |
| `jenkins/Dockerfile` | Builds `jenkins/jenkins:lts-jdk17` with the setup wizard enabled |
| `Vagrantfile` | Provisions an Ubuntu 22.04 VM (`192.168.56.10`) with Docker CE and Terraform |
| `provider.tf` | Configures `kreuzwerker/docker` and `hashicorp/random` |
| `main.tf` | Creates `docker_network`, `docker_volume`, `docker_image` (with `triggers`), and `docker_container` (with `replace_triggered_by`) |
| `variables.tf` | Input variables (`docker_host`, `host_ip`, `external_port`, `agent_port`, etc.) |
| `outputs.tf` | Outputs `jenkins_url`, container/volume details, and the `initial_password_command` |
| `terraform.tfvars.example` | Sample overrides for fixed port `8080` or Vagrant VM IP |

## Option 1: Run Locally with Docker

```bash
cd terraform-docker-jenkins-lab

terraform init
terraform plan
terraform apply -auto-approve -var="container_name=jenkins-server" -var="external_port=8080"
```

Open `http://127.0.0.1:8080` (or the `jenkins_url` output).

## Option 2: Run Inside a Vagrant VM (devsecops-pipeline style)

```bash
cd terraform-docker-jenkins-lab

# 1. Start and provision the Ubuntu VM with Docker & Terraform
vagrant up

# 2. SSH into the VM and deploy Jenkins with Terraform
vagrant ssh
cd /vagrant
terraform init
terraform apply -auto-approve -var="host_ip=192.168.56.10" -var="external_port=8080"
```

Access Jenkins from your host browser at `http://192.168.56.10:8080` (or `http://127.0.0.1:8080` via forwarded port).

## Get Initial Admin Password

Just like `/var/lib/jenkins/secrets/initialAdminPassword` on a VM install, Terraform outputs the exact command to read it from the container:

```bash
$(terraform output -raw initial_password_command)
```

## Cleanup

```bash
terraform destroy -auto-approve
# If using Vagrant:
vagrant destroy -f
```

