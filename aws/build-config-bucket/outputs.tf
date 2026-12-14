output "bucket" {
  value = aws_s3_bucket.this.id
}

output "file_uris" {
  description = "key => s3:// URI, for the Amplify TVS_ENV_FILES setting."
  value       = { for k, _ in var.files : k => "s3://${aws_s3_bucket.this.id}/${k}" }
}
