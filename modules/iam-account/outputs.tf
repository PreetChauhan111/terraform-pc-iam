output "iam_account_password_policy_expire_passwords" {
  description = "Indicates whether passwords in the account expire"
  value       = module.iam_account.iam_account_password_policy_expire_passwords
}
