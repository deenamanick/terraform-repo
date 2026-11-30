# Terraform Docker Modules (Root Project)

> Covers **Section 15 (Terraform Modules)** of `Terraform.md` — replacing `terraform-custom-module-root` (`aws-custom-module`) with a local Docker module.

## What You Will Learn

1. **Module Structure**: Organizing reusable infrastructure under `./modules/web_service/`.
2. **Calling Modules**: Instantiating the same module multiple times (`dev_web`, `staging_web`, `prod_web`) with different inputs.
3. **Module Outputs**: Consuming `module.<name>.<output>` in the root `outputs.tf`.
4. **DRY Infrastructure**: Managing multiple environments consistently without duplicating `docker_container` blocks.

## Quick Start

```bash
cd terraform-docker-modules

terraform init
terraform plan
terraform apply -auto-approve
```

Verify outputs and test each environment:

```bash
terraform output
curl http://127.0.0.1:8301
curl http://127.0.0.1:8302
curl http://127.0.0.1:8303
```

## Cleanup

```bash
terraform destroy -auto-approve
```

