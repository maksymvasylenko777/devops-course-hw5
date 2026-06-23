variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "devops-course-hw5"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,38}[a-z0-9]$", var.project_name))
    error_message = "Use 3-40 lowercase letters, numbers, and hyphens. Start and end with a letter or number."
  }
}

variable "iam_user_name" {
  type    = string
  default = "devops-course-hw5-user"

  validation {
    condition     = can(regex("^[A-Za-z0-9+=,.@_-]{1,64}$", var.iam_user_name))
    error_message = "Use a valid IAM user name up to 64 characters."
  }
}

variable "force_destroy_buckets" {
  type    = bool
  default = true
}
