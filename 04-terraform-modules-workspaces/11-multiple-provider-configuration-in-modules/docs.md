# Terraform Provider Alias Steps

## Step 1: Pass Provider Explicitly (Root Module)

Pass the required aliased provider configuration from the root module to the child module using the **`providers`** argument.

**Example:**

```hcl
# Root module

provider "aws" {
  region = "us-east-1"
}

provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}

module "sg" {
  source = "./modules/network"

  providers = {
    aws.prod = aws.mumbai
  }
}
```

- `aws.prod = aws.mumbai` → Maps the root module's Mumbai provider configuration to `aws.prod` in the child module.
- The default `aws` provider configuration is automatically inherited by the child module.

## Step 2: Declare Configuration Alias (Child Module)

Declare the additional provider alias that the child module expects using **`configuration_aliases`**.

**Example:**

```hcl
# Child module: modules/network/sg.tf

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"

      configuration_aliases = [aws.prod]
    }
  }
}
```

- `configuration_aliases` tells Terraform that the child module expects an additional provider configuration named `aws.prod`.

## Step 3: Use Provider Meta-Argument (Child Module)

Use the **`provider`** meta-argument to select the required provider configuration for a specific resource.

**Example:**

```hcl
# Child module: modules/network/sg.tf

resource "aws_security_group" "dev" {
  name = "dev-sg"
}

resource "aws_security_group" "prod" {
  name     = "prod-sg"
  provider = aws.prod
}
```

- `dev-sg` → Uses the default AWS provider configuration (US East).
- `prod-sg` → Uses the `aws.prod` provider configuration (Mumbai).

## Quick Revision

| Step | What to do | Where |
|---|---|---|
| 1 | Pass aliased provider explicitly | Root module |
| 2 | Declare configuration alias | Child module |
| 3 | Use provider meta-argument | Child module |

**Remember the sequence:**

1. Pass the provider.
2. Declare the alias.
3. Use the provider.

**Important:** The provider alias declared in `configuration_aliases` must match the provider mapping used in the root module.