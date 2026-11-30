output "minio_api_url" {
  value       = "http://127.0.0.1:9000"
  description = "S3-compatible endpoint for Terraform backend"
}

output "minio_console_url" {
  value       = "http://127.0.0.1:9001"
  description = "MinIO web console URL (login: minioadmin / minioadmin)"
}

output "state_bucket" {
  value       = var.bucket_name
  description = "Bucket created for remote Terraform state"
}

