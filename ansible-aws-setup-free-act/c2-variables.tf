variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "access_key" {
  description = "AWS Access Key (optional if using aws configure or environment variables)"
  type        = string
  default     = ""
  sensitive   = true
}

variable "secret_key" {
  description = "AWS Secret Key (optional if using aws configure or environment variables)"
  type        = string
  default     = ""
  sensitive   = true
}

variable "ami_id" {
  description = "AMI ID for Amazon Linux 2 (us-east-1). Hardcoded to avoid ec2:DescribeImages SCP restrictions."
  type        = string
  default     = "ami-06aad1f84b1a6bce9"
}

variable "instance_type" {
  description = "EC2 Instance Type - t2.micro or t3.micro for Free Tier"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Optional existing Key Pair name in AWS. Leave null if SCP blocks ec2:ImportKeyPair."
  type        = string
  default     = null
}

variable "worker_count" {
  description = "Number of Ansible worker nodes"
  type        = number
  default     = 2
}
