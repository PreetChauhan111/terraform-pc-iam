# terraform-pc-iam

Wrapper module for [terraform-aws-modules/iam/aws](https://registry.terraform.io/modules/terraform-aws-modules/iam/aws/6.4.0).

The root module wraps `iam-account`. Use the submodules under `modules/` for other IAM resources.

## Usage

```hcl
module "iam" {
  source = "./terraform-pc-iam"

  account_alias           = "my-company"
  minimum_password_length = 16
  require_symbols         = true
}
```

## Submodules

| Name | Description |
|------|-------------|
| [iam-account](./modules/iam-account) | IAM account alias and password policy |
| [iam-role](./modules/iam-role) | IAM role with OIDC/SAML trust support |
| [iam-role-for-service-accounts](./modules/iam-role-for-service-accounts) | IAM role for EKS service accounts (IRSA) |
| [iam-oidc-provider](./modules/iam-oidc-provider) | IAM OIDC identity provider |
| [iam-group](./modules/iam-group) | IAM group with policy and membership |
| [iam-user](./modules/iam-user) | IAM user with login profile and access key |
| [iam-policy](./modules/iam-policy) | Standalone IAM policy |
| [iam-read-only-policy](./modules/iam-read-only-policy) | Read-only IAM policy for a list of services |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.7 |
| aws | >= 6.28 |
