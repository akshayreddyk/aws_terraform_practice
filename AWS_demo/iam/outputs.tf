output "role_arn" {
  description = "ARN of the newly created IAM role"
  value       = aws_iam_role.terraform_role.arn
}

output "policy_arn" {
  description = "ARN of the IAM policy attached to the role"
  value       = aws_iam_policy.s3_policy.arn
}
