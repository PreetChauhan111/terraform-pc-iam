module "iam_user" {
  source  = "terraform-aws-modules/iam/aws//modules/iam-user"
  version = "6.4.0"

  create                           = var.create
  name                             = var.name
  path                             = var.path
  permissions_boundary             = var.permissions_boundary
  force_destroy                    = var.force_destroy
  policies                         = var.policies
  create_login_profile             = var.create_login_profile
  password_reset_required          = var.password_reset_required
  password_length                  = var.password_length
  pgp_key                          = var.pgp_key
  create_access_key                = var.create_access_key
  access_key_status                = var.access_key_status
  create_ssh_key                   = var.create_ssh_key
  ssh_public_key                   = var.ssh_public_key
  ssh_key_encoding                 = var.ssh_key_encoding
  create_inline_policy             = var.create_inline_policy
  inline_policy_permissions        = var.inline_policy_permissions
  source_inline_policy_documents   = var.source_inline_policy_documents
  override_inline_policy_documents = var.override_inline_policy_documents
  tags                             = var.tags
}
