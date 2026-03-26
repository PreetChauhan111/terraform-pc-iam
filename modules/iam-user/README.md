# iam-user

Wrapper submodule for [terraform-aws-modules/iam/aws//modules/iam-user](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/latest/submodules/iam-user).

## Usage

```hcl
module "iam_user" {
  source = "./modules/iam-user"

  name                    = "john.doe"
  force_destroy           = true
  pgp_key                 = "keybase:username"
  password_reset_required = true

  tags = {
    Environment = "dev"
  }
}
```
