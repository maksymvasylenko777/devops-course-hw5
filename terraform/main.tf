data "aws_caller_identity" "current" {}

locals {
  bucket_name_prefix = "${var.project_name}-${data.aws_caller_identity.current.account_id}"

  buckets = {
    bucket1 = "${local.bucket_name_prefix}-bucket-1"
    bucket2 = "${local.bucket_name_prefix}-bucket-2"
    bucket3 = "${local.bucket_name_prefix}-bucket-3"
  }
}

resource "aws_s3_bucket" "homework" {
  for_each = local.buckets

  bucket        = each.value
  force_destroy = var.force_destroy_buckets

  tags = {
    Name       = each.value
    BucketRole = each.key
  }
}

resource "aws_s3_bucket_public_access_block" "homework" {
  for_each = aws_s3_bucket.homework

  bucket = each.value.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "homework" {
  for_each = aws_s3_bucket.homework

  bucket = each.value.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_iam_user" "homework" {
  name          = var.iam_user_name
  path          = "/"
  force_destroy = true

  tags = {
    Name = var.iam_user_name
  }
}

resource "aws_iam_user_login_profile" "homework" {
  user                    = aws_iam_user.homework.name
  password_length         = 20
  password_reset_required = true
}

data "aws_iam_policy_document" "bucket_two_access" {
  statement {
    sid = "ListAllBuckets"

    actions = [
      "s3:ListAllMyBuckets"
    ]

    resources = [
      "*"
    ]
  }

  statement {
    sid = "ReadBuckets"

    actions = [
      "s3:GetBucketLocation",
      "s3:ListBucket"
    ]

    resources = [
      for bucket in aws_s3_bucket.homework : bucket.arn
    ]
  }

  statement {
    sid = "ReadObjects"

    actions = [
      "s3:GetObject",
      "s3:GetObjectAcl"
    ]

    resources = [
      for bucket in aws_s3_bucket.homework : "${bucket.arn}/*"
    ]
  }

  statement {
    sid = "WriteBucketTwoObjects"

    actions = [
      "s3:PutObject",
      "s3:PutObjectAcl"
    ]

    resources = [
      "${aws_s3_bucket.homework["bucket2"].arn}/*"
    ]
  }
}

resource "aws_iam_policy" "bucket_two_access" {
  name        = "${var.project_name}-bucket-two-access"
  description = "Allow read access to all homework buckets and write access only to bucket 2."
  policy      = data.aws_iam_policy_document.bucket_two_access.json

  tags = {
    Name = "${var.project_name}-bucket-two-access"
  }
}

resource "aws_iam_user_policy_attachment" "bucket_two_access" {
  user       = aws_iam_user.homework.name
  policy_arn = aws_iam_policy.bucket_two_access.arn
}
