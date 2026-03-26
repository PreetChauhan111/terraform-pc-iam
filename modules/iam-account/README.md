# iam-account

Wrapper submodule for [terraform-aws-modules/iam/aws//modules/iam-account](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/latest/submodules/iam-account).

## Usage

```hcl
module "iam_account" {
  source = "./modules/iam-account"

  account_alias           = "my-company"
  minimum_password_length = 16
  require_symbols         = true
}
```
