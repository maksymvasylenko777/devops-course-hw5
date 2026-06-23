output "bucket_names" {
  description = "Created S3 bucket names."
  value = {
    for key, bucket in aws_s3_bucket.homework : key => bucket.bucket
  }
}

output "bucket_two_name" {
  description = "Bucket where the IAM user can read and write objects."
  value       = aws_s3_bucket.homework["bucket2"].bucket
}

output "iam_user_name" {
  description = "IAM user name for AWS console login."
  value       = aws_iam_user.homework.name
}

output "aws_console_sign_in_url" {
  description = "AWS console sign-in URL for this account."
  value       = "https://${data.aws_caller_identity.current.account_id}.signin.aws.amazon.com/console"
}

output "console_password" {
  description = "Temporary AWS console password."
  value       = aws_iam_user_login_profile.homework.password
  sensitive   = true
}
