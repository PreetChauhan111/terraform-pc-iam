# iam-group

Wrapper submodule for [terraform-aws-modules/iam/aws//modules/iam-group](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/latest/submodules/iam-group).

## Usage

```hcl
module "iam_group" {
  source = "./modules/iam-group"

  name  = "developers"
  users = ["user1", "user2"]

  policies = {
    ReadOnly = "arn:aws:iam::aws:policy/ReadOnlyAccess"
  }

  tags = {
    Environment = "dev"
  }
}
```
