variable "docker_host" {
  type        = string
  description = "Docker daemon socket or remote SSH endpoint (e.g. ssh://vagrant@192.168.56.10)"
  default     = "unix:///var/run/docker.sock"
}

variable "host_ip" {
  type        = string
  description = "Host IP address used to build the Jenkins URL output (e.g. 192.168.56.10 for Vagrant)"
  default     = "127.0.0.1"
}

variable "image" {
  type        = string
  description = "Docker image name/tag to build locally for Jenkins"
  default     = "jenkins-lab:lts-jdk17"
}

variable "keep_image_locally" {
  type        = bool
  description = "Whether to keep the Docker image locally after terraform destroy"
  default     = false
}

variable "container_name" {
  type        = string
  description = "Optional Jenkins container name (auto-generated if null)"
  default     = null
}

variable "network_name" {
  type        = string
  description = "Name of the dedicated Docker bridge network"
  default     = "jenkins-lab-net"
}

variable "volume_name" {
  type        = string
  description = "Persistent Docker volume name for /var/jenkins_home"
  default     = "jenkins-home-data"
}

variable "internal_port" {
  type        = number
  description = "Jenkins web UI internal container port"
  default     = 8080
}

variable "external_port" {
  type        = number
  description = "Optional host port mapped to Jenkins port 8080 (random 8080-8999 if null)"
  default     = null
}

variable "agent_port" {
  type        = number
  description = "Host port mapped to Jenkins JNLP agent port 50000"
  default     = 50000
}

