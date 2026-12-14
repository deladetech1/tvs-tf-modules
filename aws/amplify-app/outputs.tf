output "app_id" {
  value = aws_amplify_app.this.id
}

output "default_domain" {
  value = aws_amplify_app.this.default_domain
}

output "service_role_name" {
  description = "Name of the service role, for attaching policies (e.g. read the build config bucket)."
  value       = var.iam_service_role_arn == null ? null : element(split("/", var.iam_service_role_arn), length(split("/", var.iam_service_role_arn)) - 1)
}
