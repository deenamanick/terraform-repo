# Terraform Local Provisioners

> Covers **Section 12 (Terraform Provisioners)** of `Terraform.md` using a local SSH-enabled Docker container instead of an AWS EC2 instance.

## What You Will Learn

1. **`local-exec` Provisioner**: Running shell commands on the machine executing Terraform (both on creation and `when = destroy`).
2. **`file` Provisioner**: Copying local configuration files (`files/app.conf`) to a remote target over SSH.
3. **`remote-exec` Provisioner**: Executing inline shell commands on the target over SSH using `connection {}`.
4. **`terraform_data` & `tls_private_key`**: Triggering provisioners cleanly without cloud-specific resources.
5. **Best Practice**: Understanding why provisioners are a last resort compared to immutable images or cloud-init.

## Quick Start

```bash
cd terraform-local-provisioners

terraform init
terraform plan
terraform apply -auto-approve
```

Verify all three provisioners ran:

```bash
cat provisioner.log
docker exec terraform-ssh-target cat /tmp/app.conf
docker exec terraform-ssh-target cat /tmp/provisioned_by_terraform.txt
```

## Cleanup

```bash
terraform destroy -auto-approve
cat provisioner.log
```

