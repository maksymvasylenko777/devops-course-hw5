# HW5: AWS IAM User And S3 Access With Terraform

## Goal

Create an IAM user that can log in to the AWS web console, create 3 S3 buckets, and allow this user to see all buckets but read and write objects only in bucket 2.

## What Terraform Creates

- 3 private S3 buckets.
- IAM user for the homework.
- AWS console login profile for that user.
- IAM policy with S3 permissions.
- IAM policy attachment for the created user.

## Access Model

The IAM user receives these permissions:

- `s3:ListAllMyBuckets` for all S3 buckets in the account.
- `s3:GetBucketLocation` for bucket metadata in the S3 console.
- `s3:ListBucket` for all 3 created buckets.
- `s3:GetObject` and `s3:GetObjectAcl` for objects in all 3 created buckets.
- `s3:PutObject` and `s3:PutObjectAcl` only for objects in bucket 2.

The user can see and read all 3 buckets, but can upload or update objects only in bucket 2.

## Prerequisites

- AWS CLI installed and configured with an admin-capable profile.
- Terraform installed.

Check AWS access:

```bash
aws sts get-caller-identity --profile YOUR_ADMIN_PROFILE
```

Set the profile for the current terminal:

```bash
export AWS_PROFILE=YOUR_ADMIN_PROFILE
```

## Run Terraform

Go to the Terraform folder:

```bash
cd HW5/terraform
```

Initialize Terraform:

```bash
terraform init
```

Format files:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

Create a plan:

```bash
terraform plan
```

Apply:

```bash
terraform apply
```

Type `yes` when Terraform asks for confirmation.

## Get Login Details

Show the AWS console sign-in URL:

```bash
terraform output aws_console_sign_in_url
```

Show the IAM user name:

```bash
terraform output iam_user_name
```

Show the temporary console password:

```bash
terraform output -raw console_password
```

After the first login, AWS will ask you to set a new password.

## What To Screenshot

For the homework report, capture:

1. The IAM policy JSON that Terraform created.
2. The policy attachment on the IAM user.
3. The S3 console where the user sees all 3 buckets.
4. Successful read from bucket 1, bucket 2, and bucket 3.
5. Successful upload to bucket 2.
6. Access denied when trying to upload to bucket 1 or bucket 3.

## Cleanup

Destroy resources after the screenshots:

```bash
terraform destroy
```

Type `yes` when Terraform asks for confirmation.

## Security Notes

- Do not commit Terraform state files.
- Do not commit AWS credentials.
- Do not hardcode passwords in Terraform files.
- The generated console password is stored in Terraform state, so keep `terraform.tfstate` local and private.
- Delete the IAM user after finishing the homework if you no longer need it.
