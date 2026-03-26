# iam-oidc-provider

Wrapper submodule for [terraform-aws-modules/iam/aws//modules/iam-oidc-provider](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/latest/submodules/iam-oidc-provider).

## Usage

```hcl
module "iam_oidc_provider" {
  source = "./modules/iam-oidc-provider"

  url = "https://token.actions.githubusercontent.com"

  tags = {
    Environment = "dev"
  }
}
```
