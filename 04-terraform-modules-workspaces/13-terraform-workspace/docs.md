# Terraform Workspaces

## 1. What are Terraform Workspaces?

- Terraform workspaces allow us to manage multiple deployments using the same Terraform configuration files.
- Each workspace maintains a separate Terraform state file.
- The default workspace is named `default`.
- Terraform creates the `default` workspace automatically.
- Workspaces can be used for environments such as `dev`, `staging`, and `production`.
- Switching workspaces does not change Terraform configuration files.
- Creating a workspace does not automatically create infrastructure.
- Depending on the workspace being used, the value of a specific argument in your Terraform code can also change.
- Each workspace has its own state, so resources managed in one workspace are tracked separately from resources in another.
- Workspaces share the same Terraform configuration and backend.
- Workspaces are useful when you want to manage similar infrastructure with different state files.

## 2. Important Commands

| Command | Description |
|---|---|
| `terraform workspace list` | List all workspaces |
| `terraform workspace show` | Show current workspace |
| `terraform workspace new dev` | Create and switch to a new workspace |
| `terraform workspace select dev` | Switch to an existing workspace |
| `terraform workspace delete dev` | Delete a workspace |
| `terraform workspace show` | Display the currently selected workspace |

## 3. Example Workflow

```bash
# Check current workspace
terraform workspace show

# Create a new workspace
terraform workspace new dev

# List all workspaces
terraform workspace list

# Switch to default workspace
terraform workspace select default

# Switch to dev workspace
terraform workspace select dev

# Delete dev workspace
terraform workspace delete dev
```

## 4. Workspace-Specific Values

We can use `terraform.workspace` to get the name of the currently selected workspace.

Example:

```hcl
resource "aws_instance" "web" {
  ami           = "ami-12345678"
  instance_type = terraform.workspace == "dev" ? "t2.micro" : "t2.medium"
}
```

- `terraform.workspace` returns the current workspace name.
- We can use conditional expressions to assign different values based on the workspace.

## 5. Important Points to Remember

- The `default` workspace cannot be deleted.
- You cannot delete a workspace that has resources managed by it. Its state must be empty.
- Creating a workspace does not create any infrastructure.
- Each workspace has a separate state file.
- All workspaces use the same Terraform configuration.
- Workspaces are not suitable for completely different configurations or strong environment isolation.
- Terraform workspaces are different from separate directories containing independent Terraform configurations.

## 6. Terraform Workspace State Location

For the local backend, Terraform stores workspace state files as follows:

```text
terraform.tfstate.d/
├── dev/
│   └── terraform.tfstate
└── staging/
    └── terraform.tfstate
```

The default workspace state is stored in:

```text
terraform.tfstate
```