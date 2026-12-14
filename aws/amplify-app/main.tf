# One AWS Amplify (Gen 1) hosting app: the app, its branches and its custom
# domain. Written to IMPORT the apps first created in the console, so every
# setting here mirrors what the console holds; a plan after import must show no
# changes before anything else is edited.

resource "aws_amplify_app" "this" {
  name                 = var.name
  repository           = var.repository
  platform             = var.platform
  iam_service_role_arn = var.iam_service_role_arn
  build_spec           = var.build_spec
  custom_headers       = var.custom_headers

  environment_variables = var.environment_variables

  enable_auto_branch_creation = false
  enable_branch_auto_build    = false
  enable_branch_auto_deletion = false
  enable_basic_auth           = false

  dynamic "custom_rule" {
    for_each = var.custom_rules
    content {
      source    = custom_rule.value.source
      target    = custom_rule.value.target
      status    = custom_rule.value.status
      condition = custom_rule.value.condition
    }
  }

  cache_config {
    type = var.cache_type
  }

  job_config {
    build_compute_type = var.build_compute_type
  }

  tags = var.tags

  lifecycle {
    # The repository connection is made once in the console (GitHub App) and
    # the API never returns it; Terraform must neither store nor reset it.
    ignore_changes = [access_token, oauth_token, basic_auth_credentials]
  }
}

resource "aws_amplify_branch" "this" {
  for_each = var.branches

  app_id            = aws_amplify_app.this.id
  branch_name       = each.key
  stage             = each.value.stage
  framework         = each.value.framework
  enable_auto_build = each.value.enable_auto_build
  display_name      = coalesce(each.value.display_name, each.key)
  ttl               = each.value.ttl

  environment_variables = each.value.environment_variables

  enable_notification         = false
  enable_basic_auth           = false
  enable_performance_mode     = false
  enable_pull_request_preview = false

  tags = var.tags

  lifecycle {
    ignore_changes = [basic_auth_credentials]
  }
}

resource "aws_amplify_domain_association" "this" {
  count = var.domain == null ? 0 : 1

  app_id                 = aws_amplify_app.this.id
  domain_name            = var.domain.domain_name
  enable_auto_sub_domain = var.domain.enable_auto_sub_domain
  wait_for_verification  = var.domain.wait_for_verification

  certificate_settings {
    type = "AMPLIFY_MANAGED"
  }

  dynamic "sub_domain" {
    for_each = var.domain.sub_domains
    content {
      branch_name = sub_domain.value.branch_name
      prefix      = sub_domain.value.prefix
    }
  }

  depends_on = [aws_amplify_branch.this]
}
