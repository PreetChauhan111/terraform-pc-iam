module "iam_group" {
  source  = "terraform-aws-modules/iam/aws//modules/iam-group"
  version = "6.4.0"

  create                             = var.create
  name                               = var.name
  path                               = var.path
  users                              = var.users
  users_account_id                   = var.users_account_id
  policies                           = var.policies
  create_policy                      = var.create_policy
  policy_name                        = var.policy_name
  policy_description                 = var.policy_description
  policy_path                        = var.policy_path
  policy_use_name_prefix             = var.policy_use_name_prefix
  permissions                        = var.permissions
  enable_self_management_permissions = var.enable_self_management_permissions
  enable_mfa_enforcement             = var.enable_mfa_enforcement
  tags                               = var.tags
}
