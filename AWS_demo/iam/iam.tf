data "aws_caller_identity" "current" {}

data "aws_iam_policy_document" "trust" {
  # Always allow the *root* of this account …
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    # principals {
    #   type = "AWS"
    #   identifiers = [
    #     "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
    #   ]
    # }
    # principals {
    #   type = "AWS"
    #   identifiers = [
    #     "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/demo_user"
    #   ]
    # }
    principals {
      identifiers = ["glue.amazonaws.com"]
      type = "Service"
    }
  }
}

data "aws_iam_policy_document" "s3_access" {
  statement {
    effect = "Allow"
    actions = ["s3:*", "glue:*", "cloudwatch:*", "lakeformation:*"]
    resources = var.bucket_arns
  }
}

data "aws_iam_policy_document" "log_group_access" {
  statement {
    effect = "Allow"
    actions = ["logs:*"]
    resources = ["arn:aws:logs:*:*:log-group:/aws-glue/*",
      "arn:aws:logs:*:*:log-group:/aws-glue/*:log-stream:*"]
  }
}
# resource "aws_iam_policy" "s3_perms" {
#   name   = "${var.admin_role}-policy"
#   policy = data.aws_iam_policy_document.s3_perms.json
# }
#
# resource "aws_iam_role_policy_attachment" "attach" {
#   role       = aws_iam_role.this.name
#   policy_arn = aws_iam_policy.s3_perms.arn
# }
# Create the IAM role
resource "aws_iam_role" "terraform_role" {
  name               = "terraform-s3-role"
  assume_role_policy = data.aws_iam_policy_document.trust.json
}

# Create the IAM policy
resource "aws_iam_policy" "s3_policy" {
  name        = "terraform-s3-policy"
  description = "Policy for S3 access"
  policy      = data.aws_iam_policy_document.s3_access.json
}

resource "aws_iam_policy" "logs_policy" {
  name = "terraform-logs-policy"
  policy = data.aws_iam_policy_document.log_group_access.json
}

# Attach the policy to the role
resource "aws_iam_role_policy_attachment" "s3_policy_attach" {
  role       = aws_iam_role.terraform_role.name
  policy_arn = aws_iam_policy.s3_policy.arn
}

resource "aws_iam_role_policy_attachment" "logs_policy_attach" {
  role       = aws_iam_role.terraform_role.name
  policy_arn = aws_iam_policy.logs_policy.arn
}

resource "aws_iam_role_policy_attachment" "glue_service_role" {
  role       = aws_iam_role.terraform_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}