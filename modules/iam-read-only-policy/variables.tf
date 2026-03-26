variable "create" {
  description = "Controls if resources should be created (affects all resources)"
  type        = bool
  default     = true
}

variable "create_policy" {
  description = "Controls if IAM policy should be created. Set to false to generate the policy JSON without creating the policy itself"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name to use on IAM policy created"
  type        = string
  default     = null
}

variable "use_name_prefix" {
  description = "Determines whether the IAM policy name is used as a prefix"
  type        = bool
  default     = true
}

variable "path" {
  description = "Path of IAM policy"
  type        = string
  default     = null
}

variable "description" {
  description = "The description of the policy"
  type        = string
  default     = null
}

variable "allowed_services" {
  description = "List of services to allow Get/List/Describe/View options. Service name should be the same as corresponding service IAM prefix"
  type        = list(string)
  default     = []
}

variable "allow_cloudwatch_logs_query" {
  description = "Allows StartQuery/StopQuery/FilterLogEvents CloudWatch actions"
  type        = bool
  default     = true
}

variable "allow_predefined_sts_actions" {
  description = "Allows GetCallerIdentity/GetSessionToken/GetAccessKeyInfo sts actions"
  type        = bool
  default     = true
}

variable "allow_web_console_services" {
  description = "Allows List/Get/Describe/View actions for services used when browsing AWS console"
  type        = bool
  default     = true
}

variable "web_console_services" {
  description = "List of web console services to allow"
  type        = list(string)
  default     = ["resource-groups", "tag", "health", "ce"]
}

variable "source_inline_policy_documents" {
  description = "List of IAM policy documents merged into the exported document. Statements must have unique sids"
  type        = list(string)
  default     = []
}

variable "override_inline_policy_documents" {
  description = "List of IAM policy documents merged into the exported document. Statements with non-blank sids will override statements with the same sid"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}
