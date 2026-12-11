variable "log_analytics_workspace_name" {
  type = string
}

variable "resource_group_name" {
  type        = string
}

variable "resource_group_location" {
  type        = string
}

variable "tags" {
  type        = map(string)
}

variable "retention_in_days" {
  type = number
}

variable "sku" {
  type = string
}

variable "subscription_id" {
  type = string
}

# Daily ingestion cap in GB; -1 = no cap. Past the cap the workspace drops
# everything until the next UTC day (reset time), so a cap belongs on a
# non-production workspace only.
variable "daily_quota_gb" {
  type    = number
  default = -1
}
