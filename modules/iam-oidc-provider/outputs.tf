output "arn" {
  description = "The ARN assigned by AWS for this provider"
  value       = module.iam_oidc_provider.arn
}

output "url" {
  description = "The URL of the identity provider. Corresponds to the iss claim"
  value       = module.iam_oidc_provider.url
}
