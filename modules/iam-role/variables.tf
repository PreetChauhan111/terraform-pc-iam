variable "create" {
  description = "Controls if resources should be created (affects all resources)"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name to use on IAM role created"
  type        = string
  default     = null
}

variable "use_name_prefix" {
  description = "Determines whether the IAM role name is used as a prefix"
  type        = bool
  default     = true
}

variable "description" {
  description = "Description of the role"
  type        = string
  default     = null
}

variable "path" {
  description = "Path of IAM role"
  type        = string
  default     = null
}

variable "max_session_duration" {
  description = "Maximum session duration (in seconds) for the role. Value from 1 hour to 12 hours"
  type        = number
  default     = null
}

variable "permissions_boundary" {
  description = "ARN of the policy used to set the permissions boundary for the IAM role"
  type        = string
  default     = null
}

variable "policies" {
  description = "Policies to attach to the IAM role in `{'static_name' = 'policy_arn'}` format"
  type        = map(string)
  default     = {}
}

variable "create_instance_profile" {
  description = "Determines whether to create an instance profile"
  type        = bool
  default     = false
}

variable "create_inline_policy" {
  description = "Determines whether to create an inline policy"
  type        = bool
  default     = false
}

variable "inline_policy_permissions" {
  description = "A map of IAM policy statements for inline policy permissions"
  type        = any
  default     = null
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

variable "trust_policy_permissions" {
  description = "A map of IAM policy statements for custom trust policy permissions"
  type        = any
  default     = null
}

variable "trust_policy_conditions" {
  description = "Condition constraints applied to the trust policy(s) enabled"
  type = list(object({
    test     = string
    variable = string
    values   = list(string)
  }))
  default = []
}

variable "enable_github_oidc" {
  description = "Enable GitHub OIDC provider trust for the role"
  type        = bool
  default     = false
}

variable "enable_bitbucket_oidc" {
  description = "Enable Bitbucket OIDC provider trust for the role"
  type        = bool
  default     = false
}

variable "enable_oidc" {
  description = "Enable OIDC provider trust for the role"
  type        = bool
  default     = false
}

variable "enable_saml" {
  description = "Enable SAML provider trust for the role"
  type        = bool
  default     = false
}

variable "github_provider" {
  description = "The GitHub OIDC provider URL without the https:// prefix"
  type        = string
  default     = "token.actions.githubusercontent.com"
}

variable "oidc_provider_urls" {
  description = "List of URLs of the OIDC Providers"
  type        = list(string)
  default     = []
}

variable "oidc_audiences" {
  description = "The audience to be added to the role policy"
  type        = list(string)
  default     = []
}

variable "oidc_subjects" {
  description = "The fully qualified OIDC subjects to be added to the role policy"
  type        = list(string)
  default     = []
}

variable "oidc_wildcard_subjects" {
  description = "The OIDC subject using wildcards to be added to the role policy"
  type        = list(string)
  default     = []
}

variable "oidc_account_id" {
  description = "An overriding AWS account ID where the OIDC provider lives"
  type        = string
  default     = null
}

variable "saml_provider_ids" {
  description = "List of SAML provider IDs"
  type        = list(string)
  default     = []
}

variable "saml_endpoints" {
  description = "List of AWS SAML endpoints"
  type        = list(string)
  default     = ["https://signin.aws.amazon.com/saml"]
}

variable "saml_trust_actions" {
  description = "Additional assume role trust actions for the SAML federated statement"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "A map of tags to add to all resources"
  type        = map(string)
  default     = {}
}
