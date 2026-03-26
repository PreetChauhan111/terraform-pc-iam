output "arn" {
  description = "The ARN assigned by AWS to this policy"
  value       = module.iam_policy.arn
}

output "id" {
  description = "The policy's ID"
  value       = module.iam_policy.id
}

output "name" {
  description = "The name of the policy"
  value       = module.iam_policy.name
}

output "policy" {
  description = "The policy document"
  value       = module.iam_policy.policy
}
