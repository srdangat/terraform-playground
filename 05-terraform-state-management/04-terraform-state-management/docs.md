# Terraform State Management

## What is Terraform State Management?

- Terraform state management is used to manage and maintain the Terraform state file.
- Terraform uses the state file to track the resources it manages.
- As Terraform usage becomes more advanced, you may need to modify or manage the state.
- **It is not recommended to modify the state file manually.**
- The `terraform state` command is used for advanced state management.

## Terraform State Subcommands

| Subcommand | Description |
|---|---|
| `list` | Lists all resources within the Terraform state file. |
| `mv` | Moves an item within the Terraform state. |
| `pull` | Downloads and displays the state from remote state. |
| `push` | Uploads a local state file to remote state. |
| `rm` | Removes items from the Terraform state. |
| `show` | Displays the attributes of a single resource in the state. |
| `replace-provider` | Replaces the provider for resources in a Terraform state. |

## Common Terraform State Commands

| Command | Description |
|---|---|
| `terraform state list` | Lists all resources in the state. |
| `terraform state show <resource>` | Displays details of a specific resource. |
| `terraform state mv <source> <destination>` | Moves a resource to a new address in the state. |
| `terraform state rm <resource>` | Removes a resource from the state without destroying the actual infrastructure. |
| `terraform state pull` | Retrieves the current state from the backend. |
| `terraform state push <file>` | Pushes a local state file to the backend. |

## Important Points

- Terraform state helps Terraform track infrastructure resources.
- State management operations should be performed carefully.
- Always take a backup before performing advanced state operations.
- Removing a resource from state does not delete the actual infrastructure.
- Use Terraform commands instead of manually editing the state file.