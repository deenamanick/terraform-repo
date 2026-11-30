output "dev_url" {
  value       = module.dev_web.service_url
  description = "Dev web service URL"
}

output "staging_url" {
  value       = module.staging_web.service_url
  description = "Staging web service URL"
}

output "prod_url" {
  value       = module.prod_web.service_url
  description = "Prod web service URL"
}

