output "arn" {
  description = "The ARN assigned by AWS to this policy"
  value       = module.iam_read_only_policy.arn
}

output "id" {
  description = "The policy's ID"
  value       = module.iam_read_only_policy.id
}

output "name" {
  description = "The name of the policy"
  value       = module.iam_read_only_policy.name
}

output "policy" {
  description = "The policy document"
  value       = module.iam_read_only_policy.policy
}

output "policy_json" {
  description = "Policy document JSON"
  value       = module.iam_read_only_policy.policy_json
}
