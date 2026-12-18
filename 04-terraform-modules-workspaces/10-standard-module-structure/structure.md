## Standard Module Structure

- The standard module structure is a file and directory layout recommended by HashiCorp for reusable Terraform modules.
- A minimal recommended module structure is shown below:

**Example:**

```text
minimal-module/
├── README.md
├── main.tf
├── variables.tf
└── outputs.tf
```

**File Purpose:**

| File | Purpose |
|---|---|
| `README.md` | Describes the module, its usage, inputs, and outputs. |
| `main.tf` | Defines the main infrastructure resources. |
| `variables.tf` | Defines input variables for the module. |
| `outputs.tf` | Defines output values that can be accessed by the calling module. |