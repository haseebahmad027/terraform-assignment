# Assignment 03 — Terraform Practice

Provision an Amazon Linux EC2 instance, private MySQL RDS database and private S3 bucket using Terraform.

## Prerequisites
Terraform 1.5+, AWS CLI v2, authorized AWS credentials, default VPC with subnets in at least two availability zones in us-east-1. Instance types must be available to your account. Resources including Secrets Manager may incur charges.

## Windows PowerShell
Run in this folder after authenticating with AWS CLI (`aws configure` for authorized access keys or `aws configure sso` for SSO).

```powershell
aws sts get-caller-identity
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```
Enter `yes` after reviewing the plan and costs. RDS can take several minutes. Run `terraform output` after success. Capture apply output and EC2, RDS and S3 console screenshots in the selected region. Do not expose credentials or state files.

Create a public GitHub repository and upload only main.tf, variables.tf, outputs.tf, .gitignore, README.md and optionally .terraform.lock.hcl. Record the actual repository URL in your report.

## Cleanup
After capturing evidence, run `terraform destroy` and confirm with `yes`. Verify resources are deleted. Keep the S3 bucket empty for cleanup. The database is disposable and final snapshots are disabled; do not use it for important data. Check billing afterwards.

## Verification status
Configuration supplied for practice; not yet applied to an AWS account.
