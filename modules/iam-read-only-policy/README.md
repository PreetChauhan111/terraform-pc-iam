# iam-read-only-policy

Wrapper submodule for [terraform-aws-modules/iam/aws//modules/iam-read-only-policy](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/latest/submodules/iam-read-only-policy).

## Usage

```hcl
module "iam_read_only_policy" {
  source = "./modules/iam-read-only-policy"

  name             = "read-only"
  allowed_services = ["s3", "ec2", "rds"]

  tags = {
    Environment = "dev"
  }
}
```
