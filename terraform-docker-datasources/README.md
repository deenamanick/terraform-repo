# Terraform Docker Data Sources

> Covers **Section 13 (Data Sources)** of `Terraform.md` — replacing `aws_ami` lookups with local Docker & file data sources.

## What You Will Learn

1. **What Data Sources Are**: Querying existing resources without Terraform creating or owning them.
2. **`data "docker_registry_image"`**: Dynamically resolving an image's `sha256_digest` from the registry (equivalent to `data "aws_ami"`).
3. **`data "docker_network"`**: Looking up the pre-existing Docker `bridge` network ID.
4. **`data "local_file"`**: Reading an existing file (`site/index.html`) and mounting it into a container.

## Quick Start

```bash
cd terraform-docker-datasources

terraform init
terraform plan
terraform apply -auto-approve
```

Verify outputs and access the page:

```bash
terraform output
curl http://127.0.0.1:8201
```

## Cleanup

```bash
terraform destroy -auto-approve
```

