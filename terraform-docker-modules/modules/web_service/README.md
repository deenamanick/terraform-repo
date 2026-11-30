# Module: `web_service`

A reusable child Terraform module that deploys a standardized Docker web container for a given environment.

## What You Will Learn

1. **Child Module Encapsulation**: Defining `main.tf`, `variables.tf`, and `outputs.tf` inside `modules/web_service/`.
2. **Input Contracts**: Accepting required parameters (`service_name`, `environment`, `image_id`, `network_name`, `external_port`) and optional defaults (`internal_port`).
3. **Output Contracts**: Returning `container_name` and `service_url` back to the root module.
4. **Provider Inheritance**: Receiving the `docker` provider configuration from the calling root module.

