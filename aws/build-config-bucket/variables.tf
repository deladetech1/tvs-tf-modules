variable "aws_account_id" {
  description = "The AWS account the bucket must be in. The provider refuses any other."
  type        = string
}

variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "bucket_name" {
  description = "Private bucket holding the frontends' build settings (.env files)."
  type        = string
}

variable "files" {
  description = "Objects to keep in the bucket: key => file contents."
  type        = map(string)
  default     = {}
}

variable "reader_role_names" {
  description = "IAM roles (Amplify service roles) that may read the files. Each gets an inline policy."
  type        = list(string)
  default     = []
}

variable "tags" {
  type    = map(string)
  default = {}
}
