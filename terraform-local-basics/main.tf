# Generate a random pet name for unique resource naming
resource "random_pet" "server_name" {
  length    = 2
  separator = "-"
}

# Generate a local configuration file demonstrating interpolation & variable types
resource "local_file" "app_config" {
  filename = "${path.module}/generated/${var.environment}-config.json"
  content = jsonencode({
    app_name    = var.app_name
    environment = var.environment
    server_id   = random_pet.server_name.id
    port        = var.app_port
    debug_mode  = var.enable_debug
    regions     = var.allowed_regions
    tags        = var.tags
  })
  file_permission = "0644"
}

