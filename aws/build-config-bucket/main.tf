# The frontends' build-time settings (public addresses: NEXT_PUBLIC_*), kept as
# .env files in one private bucket instead of typed into each Amplify console.
# The Amplify build downloads its files and builds with them; a local install
# writes the same format. Versioned, so every change can be traced and undone.

resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name
  tags   = var.tags
}

resource "aws_s3_bucket_public_access_block" "this" {
  bucket                  = aws_s3_bucket.this.id
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_object" "file" {
  for_each = var.files

  bucket       = aws_s3_bucket.this.id
  key          = each.key
  content      = each.value
  content_type = "text/plain"
  etag         = md5(each.value)

  depends_on = [aws_s3_bucket_versioning.this]
}

data "aws_iam_policy_document" "read" {
  statement {
    sid       = "ReadBuildConfig"
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.this.arn}/*"]
  }
}

resource "aws_iam_role_policy" "read" {
  for_each = toset(var.reader_role_names)

  name   = "read-${var.bucket_name}"
  role   = each.value
  policy = data.aws_iam_policy_document.read.json
}
