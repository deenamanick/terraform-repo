output "environment_urls" {
  description = "Map of environment URLs built with a for expression"
  value = {
    for env, port in var.environments : env => "http://127.0.0.1:${port}"
  }
}

output "worker_names" {
  description = "List of worker container names built with a for expression"
  value       = [for w in docker_container.workers : w.name]
}

output "summary" {
  description = "Summary string using built-in functions"
  value       = "Provisioned ${local.env_count} environments (${local.env_summary}) and ${length(docker_container.workers)} workers."
}

