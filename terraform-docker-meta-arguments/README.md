# Terraform Docker Meta-Arguments & Expressions

> Covers **Sections 11 & 14** of `Terraform.md` using local Docker containers.

## What You Will Learn

1. **`count`**: Creating `N` identical worker containers using `count.index`.
2. **`for_each`**: Creating distinct per-environment web containers (`dev`, `test`, `staging`) from a `map(number)`.
3. **`depends_on`**: Enforcing explicit ordering between network, local config files, and containers.
4. **`lifecycle`**: Controlling replacement behavior with `create_before_destroy`.
5. **Expressions & Functions**: Using string interpolation, conditional expressions (`var.is_dev ? ... : ...`), built-in functions (`length`, `join`, `upper`, `keys`, `abspath`), and `for` expressions in `outputs.tf`.

## Quick Start

```bash
cd terraform-docker-meta-arguments

terraform init
terraform plan
terraform apply -auto-approve
```

Check outputs and test the endpoints:

```bash
terraform output
curl http://127.0.0.1:8101
curl http://127.0.0.1:8102
curl http://127.0.0.1:8103
```

## Cleanup

```bash
terraform destroy -auto-approve
```

