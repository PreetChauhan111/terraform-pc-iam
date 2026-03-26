# iam-policy

Wrapper submodule for [terraform-aws-modules/iam/aws//modules/iam-policy](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/latest/submodules/iam-policy).

## Usage

```hcl
module "iam_policy" {
  source = "./modules/iam-policy"

  name        = "my-policy"
  description = "My custom IAM policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action   = ["s3:GetObject"]
      Effect   = "Allow"
      Resource = "*"
    }]
  })

  tags = {
    Environment = "dev"
  }
}
```
