### Infrastructure as code

- Agents may run `fmt`, `validate` and `plan`. Never run `apply`, `destroy`, `import` or state commands.
- State lives in the remote backend only; `*.tfstate` and `.terraform/` are never committed.
- Pin provider versions in `required_providers` and commit the .terraform.lock.hcl lock file.
- Using Terraform instead of OpenTofu: swap the `opentofu` tool for `terraform` and `tofu` for `terraform` in `mise-tasks/`.
