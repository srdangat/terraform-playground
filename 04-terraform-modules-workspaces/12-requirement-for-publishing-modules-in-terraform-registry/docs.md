# Terraform Registry - Module Publishing

## 1. Requirements

To publish a module in the public Terraform Registry:

1.  **GitHub repository:** Keep the module in a public GitHub
    repository.

2.  **Repository name:** Use this format:

    `terraform-<PROVIDER>-<NAME>`

    Example: `terraform-aws-vpc`

3.  **Repository description:** Add a description to the GitHub
    repository. The Registry uses it as the module's short description.

4.  **Module structure:** Follow the standard Terraform module
    structure.

5.  **Version tags:** Use semantic version tags such as `1.0.0` or
    `v1.0.0`.

## 2. Standard Module Structure

A basic module should contain these files:

``` text
my-module/
├── README.md
├── main.tf
├── variables.tf
└── outputs.tf
```

-   `README.md` -- explains the module and how to use it.
-   `main.tf` -- contains the main Terraform configuration.
-   `variables.tf` -- defines input variables.
-   `outputs.tf` -- defines output values.

## 3. Larger Module Structure

A module can also contain:

-   `modules/` -- child or nested modules.
-   `examples/` -- example configurations showing how to use the module.

``` text
my-module/
├── README.md
├── main.tf
├── variables.tf
├── outputs.tf
├── modules/
│   └── child-module/
└── examples/
    └── basic/
        └── main.tf
```

## Quick Revision

-   Public GitHub repository.
-   Repository name: `terraform-<PROVIDER>-<NAME>`.
-   Add a repository description.
-   Follow the standard module structure.
-   Use version tags such as `v1.0.0`.