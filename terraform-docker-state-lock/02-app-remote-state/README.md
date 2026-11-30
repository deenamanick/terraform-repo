# Step 2: App Using Remote State & Locking

## What You Will Learn

1. **Remote `backend "s3"`**: Storing `terraform.tfstate` inside MinIO (`development/terraform.tfstate`) instead of on local disk.
2. **State Locking (`use_lockfile = true`)**: Observing how Terraform acquires and releases `development/terraform.tfstate.tflock` during operations.
3. **Inspecting Remote State**: Viewing the state file in the MinIO Console (`http://127.0.0.1:9001`).

## Run (After `01-minio-backend` is up)

```bash
cd 02-app-remote-state
terraform init
terraform apply -auto-approve
```

Notice there is **no** `terraform.tfstate` file in this directory — it is stored in MinIO!

## Cleanup

```bash
terraform destroy -auto-approve
cd ../01-minio-backend
terraform destroy -auto-approve
```

