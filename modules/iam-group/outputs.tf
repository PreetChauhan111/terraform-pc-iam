output "arn" {
  description = "The ARN assigned by AWS for this group"
  value       = module.iam_group.arn
}

output "id" {
  description = "The group's ID"
  value       = module.iam_group.id
}

output "name" {
  description = "The group's name"
  value       = module.iam_group.name
}

output "unique_id" {
  description = "The unique ID assigned by AWS"
  value       = module.iam_group.unique_id
}

output "users" {
  description = "List of IAM users in IAM group"
  value       = module.iam_group.users
}

output "policy_arn" {
  description = "The ARN assigned by AWS for this policy"
  value       = module.iam_group.policy_arn
}

output "policy_id" {
  description = "The policy's ID"
  value       = module.iam_group.policy_id
}

output "policy_name" {
  description = "The policy's name"
  value       = module.iam_group.policy_name
}
