module "iam_oidc_provider" {
  source  = "terraform-aws-modules/iam/aws//modules/iam-oidc-provider"
  version = "6.4.0"

  create         = var.create
  url            = var.url
  client_id_list = var.client_id_list
  tags           = var.tags
}
