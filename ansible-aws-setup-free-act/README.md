# Ansible AWS Cluster (AWS Free Tier & Sandbox Compatible)

This setup is specifically engineered to run seamlessly on **AWS Free Tier accounts** and **training sandbox accounts** (e.g. Whizlabs, AWS Academy, Corporate Training Sandboxes) governed by Service Control Policies (SCPs).

---

## 🛡️ Key Adaptations for Free Tier & Sandbox Accounts

| Issue in Standard Code | Free Tier / Sandbox Adaptation |
| :--- | :--- |
| `ec2:CreateVpc` denied by SCP | Uses `aws_default_vpc` and `aws_default_subnet` (no new VPC created) |
| `ec2:ImportKeyPair` denied by SCP | `key_name` is optional (`null` by default); password authentication (`ubuntu:ubuntu_password`) is enabled |
| `ec2:DescribeImages` denied by SCP | Hardcodes valid Amazon Linux 2 AMI ID (`ami-06aad1f84b1a6bce9` for `us-east-1`) |
| Fixed `10.0.1.x` private IPs conflict with Default VPC | Uses dynamic private IPs from AWS and injects them automatically via `templatefile` into Ansible's `/etc/hosts` and `inventory.ini` |
| Overspending Free Tier Limits | Configured with `t2.micro` instances (Free Tier eligible) |

---

## 🚀 Quick Start

### 1. Initialize Terraform
```bash
cd /media/deena/DATA/whizlabs/terraform-repo/ansible-aws-setup-free-act
terraform init
```

### 2. Review Execution Plan
```bash
terraform plan
```

### 3. Deploy
```bash
terraform apply
```

---

## 🔑 Accessing the Cluster
Once deployment completes, Terraform outputs the connection details:

```bash
ssh ubuntu@<master_public_ip>
```
- **Username:** `ubuntu`
- **Default Password:** `ubuntu_password`

### Test Ansible from the Master Node
Once logged into the master:
```bash
cd /home/ubuntu/plays
ansible all -m ping
```
All worker nodes will respond with `"ping": "pong"`.
