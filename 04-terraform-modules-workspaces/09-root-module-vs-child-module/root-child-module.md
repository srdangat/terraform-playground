## Root Module

- The root module is the main working directory where you execute Terraform commands.
- It acts as the entry point for your Terraform configuration.
- It can call one or more child modules.

**Example:**

```hcl
# Root module
module "ec2" {
  source = "../../modules/ec2"
}
```

## Child Module

- A child module is any module that is called by another module.
- It contains reusable Terraform configuration, such as resources, variables, and outputs.
- A child module can be called by the root module or another child module.

**Example:**

```hcl
# Child module: modules/ec2/main.tf

resource "aws_instance" "myec2" {
  ami           = var.ami
  instance_type = var.instance_type
}
```

## Key Difference

| Root Module | Child Module |
|---|---|
| Entry point of Terraform configuration. | Called by another module. |
| Calls child modules. | Contains reusable configurations. |
| Executes Terraform commands. | Does not execute independently when called as a module. |
| Usually contains provider configuration and module calls. | Usually contains resources, variables, and outputs. |