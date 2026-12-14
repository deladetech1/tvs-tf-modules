variable "aws_account_id" {
  description = "The AWS account this app must be in. The provider refuses any other."
  type        = string
}

variable "aws_region" {
  description = "Region the Amplify app lives in."
  type        = string
  default     = "eu-west-2"
}

variable "name" {
  description = "Amplify app name, e.g. tvs-coreplatform-ft."
  type        = string
}

variable "repository" {
  description = "GitHub repository URL the app builds from. The connection itself (GitHub App / token) is made once in the console and never stored here."
  type        = string
}

variable "platform" {
  description = "WEB (static) or WEB_COMPUTE (Next.js SSR)."
  type        = string
  default     = "WEB_COMPUTE"
}

variable "iam_service_role_arn" {
  description = "Service role the build and SSR compute run as."
  type        = string
  default     = null
}

variable "build_spec" {
  description = "Console build spec. An amplify.yml in the repository takes precedence over it."
  type        = string
  default     = null
}

variable "environment_variables" {
  description = "App-level environment variables (build time)."
  type        = map(string)
  default     = {}
}

variable "custom_rules" {
  description = "Rewrite and redirect rules, in order."
  type = list(object({
    source    = string
    target    = string
    status    = optional(string)
    condition = optional(string)
  }))
  default = []
}

variable "custom_headers" {
  description = "Custom headers YAML. Empty string = none."
  type        = string
  default     = null
}

variable "cache_type" {
  description = "AMPLIFY_MANAGED or AMPLIFY_MANAGED_NO_COOKIES."
  type        = string
  default     = "AMPLIFY_MANAGED_NO_COOKIES"
}

variable "build_compute_type" {
  description = "STANDARD_8GB, LARGE_16GB or XLARGE_72GB."
  type        = string
  default     = "STANDARD_8GB"
}

variable "branches" {
  description = "Branches to build, keyed by branch name."
  type = map(object({
    stage                 = optional(string, "PRODUCTION")
    framework             = optional(string, "Next.js - SSR")
    enable_auto_build     = optional(bool, true)
    display_name          = optional(string)
    environment_variables = optional(map(string), {})
    ttl                   = optional(string, "5")
  }))
  default = {}
}

variable "domain" {
  description = "Custom domain, or null. sub_domains: prefix '' is the domain itself, '*' every subdomain of it."
  type = object({
    domain_name            = string
    enable_auto_sub_domain = optional(bool, false)
    wait_for_verification  = optional(bool, false)
    sub_domains = list(object({
      branch_name = string
      prefix      = string
    }))
  })
  default = null
}

variable "tags" {
  description = "Tags on the app and its branches."
  type        = map(string)
  default     = {}
}
