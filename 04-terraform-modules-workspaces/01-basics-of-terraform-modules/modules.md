## Terraform Modules

Terraform Modules allow us to organize and centralize resource configurations into reusable components. They help avoid code duplication and reuse Terraform code across multiple projects and environments.

### Key Points

- **Code Reusability:** Write once and reuse across projects.
- **Code Organization:** Group related resources together.
- **Maintainability:** Easier to update and manage configurations.
- **Consistency:** Maintain standardized infrastructure.
- **Input & Output:** Pass values using variables and retrieve values using outputs.
- **Nested Modules:** A module can call other modules.

### Important Concepts

- **Root Module:** Main working directory where Terraform commands are executed.
- **Child Module:** Module called by another module.
- **Source:** Specifies the module location.
- **Variables:** Pass input values to modules.
- **Outputs:** Return values from modules.