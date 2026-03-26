output "arn" {
  description = "The ARN assigned by AWS for this user"
  value       = module.iam_user.arn
}

output "name" {
  description = "The user's name"
  value       = module.iam_user.name
}

output "unique_id" {
  description = "The unique ID assigned by AWS"
  value       = module.iam_user.unique_id
}

output "login_profile_password" {
  description = "The user password"
  value       = module.iam_user.login_profile_password
  sensitive   = true
}

output "login_profile_encrypted_password" {
  description = "The encrypted password, base64 encoded"
  value       = module.iam_user.login_profile_encrypted_password
}

output "login_profile_key_fingerprint" {
  description = "The fingerprint of the PGP key used to encrypt the password"
  value       = module.iam_user.login_profile_key_fingerprint
}

output "access_key_id" {
  description = "The access key ID"
  value       = module.iam_user.access_key_id
}

output "access_key_secret" {
  description = "The access key secret"
  value       = module.iam_user.access_key_secret
  sensitive   = true
}

output "access_key_status" {
  description = "Active or Inactive. Keys are initially active, but can be made inactive by other means"
  value       = module.iam_user.access_key_status
}

output "access_key_fingerprint" {
  description = "The fingerprint of the PGP key used to encrypt the secret"
  value       = module.iam_user.access_key_fingerprint
}

output "access_key_encrypted_secret" {
  description = "The encrypted secret, base64 encoded"
  value       = module.iam_user.access_key_encrypted_secret
}

output "ssh_key_fingerprint" {
  description = "The MD5 message digest of the SSH public key"
  value       = module.iam_user.ssh_key_fingerprint
}

output "ssh_key_public_key_id" {
  description = "The unique identifier for the SSH public key"
  value       = module.iam_user.ssh_key_public_key_id
}
