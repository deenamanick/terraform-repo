# Terraform Docker State & Locking

> Covers **Section 10 (Terraform State, Remote State Storage & State Locking)** of `Terraform.md` without an AWS account, using a local **MinIO** (S3-compatible) Docker container.

## What You Will Learn

1. **Local vs. Remote State**: Why `terraform.tfstate` is local by default and how teams share state remotely.
2. **S3-Compatible Remote Backend**: Configuring `backend "s3"` against a local MinIO server.
3. **State Locking (`use_lockfile = true`)**: How Terraform creates a `.tflock` file in the bucket during `plan`/`apply` to prevent concurrent state corruption.

## Lab Steps

1. Start the local MinIO S3 server in [01-minio-backend/README.md](01-minio-backend/README.md).
2. Deploy the sample app with remote state & locking in [02-app-remote-state/README.md](02-app-remote-state/README.md).

