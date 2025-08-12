# terraform-aws-webapp

Terraform repository template that creates:
- VPC (minimal)
- Security Group for web and DB
- EC2 launch template + AutoScaling Group
- Application Load Balancer (ALB) + Listener + Target Group
- RDS MySQL instance
- Secrets Manager secret for DB credentials with rotation (7 days) implemented via Lambda
- KMS key for encryption (Secrets Manager uses it)
- EC2 Instance Profile with SSM (Session Manager) access
- CloudFront Distribution pointing to ALB

## Quick steps
1. Copy repo files locally.
2. Create a `prod.tfvars` with required values (there is a sample in `envs/prod.tfvars`).
3. Export AWS credentials locally or configure action secrets in GitHub.

Required GitHub secrets for terraform apply in workflow:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_REGION` (optional, defaults to us-east-1)
- `TF_BACKEND_S3_BUCKET` and `TF_BACKEND_DYNAMODB_TABLE` if using remote state (not configured by default)

Run locally:
```bash
terraform init
terraform plan -var-file=envs/prod.tfvars
terraform apply -var-file=envs/prod.tfvars
