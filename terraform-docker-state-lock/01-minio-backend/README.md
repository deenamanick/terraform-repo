# Step 1: Local MinIO S3 Backend

## What You Will Learn

1. **S3-Compatible Local Storage**: Running MinIO in Docker on port `9000` (S3 API) and `9001` (Web Console).
2. **Automated Bucket Bootstrapping**: Using `minio/mc` with `depends_on` to create the `terraform-state` bucket.

## Run

```bash
cd 01-minio-backend
terraform init
terraform apply -auto-approve
```

Once running, proceed to `../02-app-remote-state`.

