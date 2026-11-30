# Terraform Local Basics

> Covers **Sections 4–9** of `Terraform.md` without needing AWS, Azure, or Docker.

## What You Will Learn

1. **HCL Syntax & Structure**: `terraform`, `provider`, `resource`, `variable`, and `output` blocks.
2. **Version Constraints**: Pinning Terraform (`>= 1.5.0`) and provider versions (`~> 2.5`).
3. **Terraform Execution Phases**: Running `init`, `fmt`, `validate`, `plan`, `apply`, `show`, `output`, and `destroy`.
4. **All Variable Types**: Working with `string`, `number`, `bool`, `list(string)`, and `map(string)`.
5. **Variable Precedence**: Passing values via defaults, `terraform.tfvars`, `-var`, and `TF_VAR_*` environment variables.

## Quick Start

```bash
cd terraform-local-basics

terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply -auto-approve
```

Inspect the generated file and outputs:

```bash
cat generated/development-config.json
terraform output
terraform show
```

## Try Variable Overrides

```bash
# Override via CLI
terraform apply -auto-approve -var="environment=production" -var="enable_debug=false"

# Or copy the example tfvars file
cp terraform.tfvars.example terraform.tfvars
terraform apply -auto-approve
```

## Cleanup

```bash
terraform destroy -auto-approve
```

