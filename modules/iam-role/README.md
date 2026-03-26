# iam-role

Wrapper submodule for [terraform-aws-modules/iam/aws//modules/iam-role](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/latest/submodules/iam-role).

## Usage

```hcl
module "iam_role" {
  source = "./modules/iam-role"

  name = "my-role"

  enable_github_oidc     = true
  oidc_wildcard_subjects = ["my-org/my-repo:*"]

  policies = {
    S3ReadOnly = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
  }

  tags = {
    Environment = "dev"
  }
}
```
