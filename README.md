# AWS Infrastructure Automation Using Terraform & GitHub Actions

## 1. Project Overview

This project demonstrates automated AWS infrastructure provisioning using **Terraform** and **GitHub Actions**.

The infrastructure is deployed in the AWS Mumbai region (`ap-south-1`). GitHub Actions authenticates with AWS using OpenID Connect (OIDC), eliminating the need to store long-lived AWS access keys in GitHub Secrets.

The deployment workflow performs Terraform formatting, initialization, validation, planning, manual approval, and application of the infrastructure.

## 2. Architecture

The project provisions the following AWS resources:

- Amazon VPC
- Two public subnets
- Internet Gateway
- Route table and subnet associations
- Security group with HTTP access
- Amazon EC2 instance
- Elastic IP
- Amazon S3 application bucket
- IAM role and instance profile for EC2

The EC2 instance runs Nginx and hosts a simple deployment confirmation webpage.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform 1.17.3 | Infrastructure as Code |
| AWS Provider 6.75.0 | Terraform AWS integration |
| GitHub Actions | CI/CD automation |
| GitHub OIDC | Secure AWS authentication |
| Amazon EC2 | Application hosting |
| Amazon S3 | Application storage and Terraform remote state |
| Nginx | Web server |

## 4. Project Structure

```text
AWS-Infrastructure-Automation-Using-Terraform-GitHub-Actions/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── backend.tf
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .gitignore
└── README.md
```

## 5. Terraform Infrastructure

### Networking Module

Creates the VPC, public subnets, Internet Gateway, route table, subnet associations, and security group.

### Compute Module

Creates the EC2 instance, Elastic IP, S3 application bucket, IAM role, IAM policy, and EC2 instance profile.

### S3 Configuration

The application bucket is configured with:

- Bucket versioning enabled
- Server-side encryption using AES-256
- Public access blocked

### EC2 Configuration

The EC2 instance uses Amazon Linux 2023 and installs Nginx through its user-data script.

The web application displays:

**Successfully Deployed!**

Infrastructure provisioned using Terraform and GitHub Actions.

## 6. Remote State Management

Terraform state is stored remotely in Amazon S3.

| Configuration | Value |
|---|---|
| Backend | Amazon S3 |
| Bucket | `hiran-terraform-state-2026-1206` |
| State key | `terraform/state/terraform.tfstate` |
| AWS Region | `ap-south-1` |
| Encryption | Enabled |
| State locking | S3 lockfile |

The Terraform state file is not committed to the GitHub repository.

## 7. GitHub Actions CI/CD Pipeline

The workflow is defined in:

`.github/workflows/terraform.yml`

### Pipeline stages

1. Checkout repository
2. Set up Terraform
3. Configure AWS credentials using OIDC
4. Run Terraform formatting check
5. Initialise Terraform
6. Validate Terraform configuration
7. Retrieve the latest Amazon Linux 2023 AMI
8. Generate Terraform plan
9. Upload the plan as a GitHub Actions artifact
10. Wait for manual approval through the `production` environment
11. Apply the approved Terraform plan
12. Display Terraform outputs
13. Validate the deployed web application using HTTP

### Authentication

GitHub Actions assumes the AWS IAM role through OIDC. No permanent AWS access keys are stored in the repository.

## 8. Deployment Outputs

The successful deployment returned the following outputs:

| Output | Deployed value |
|---|---|
| Application URL | `http://13.126.6.203` |
| Elastic IP | `13.126.6.203` |
| EC2 Instance ID | `i-06106d890816c6df9` |
| S3 Bucket | `dev-app-83f59808cba5790e5c6ee2a406` |
| VPC ID | `vpc-05948b0a907e170f2` |

The application was successfully accessed through the browser and displayed the deployment confirmation webpage.

## 9. Deployment Verification

The following checks were completed:

- Terraform initialization successful
- Terraform formatting and validation successful
- Terraform plan successful
- GitHub Actions workflow completed successfully
- Manual deployment approval completed
- Terraform apply successful
- Terraform outputs retrieved successfully
- Web application HTTP validation successful
- Application accessible through the Elastic IP

## 10. Evidence and Screenshots

Add your project screenshots to a folder named `screenshots/`.

Recommended evidence:

1. GitHub Actions successful workflow summary
2. Terraform plan showing `7 to add, 0 to change, 0 to destroy`
3. Manual approval and Terraform apply successful
4. Terraform output values
5. Successfully deployed Nginx webpage in the browser

## 11. Security Considerations

- AWS authentication uses GitHub OIDC.
- No long-lived AWS access keys are stored in GitHub.
- Terraform state is stored remotely in S3.
- S3 application bucket public access is blocked.
- S3 server-side encryption is enabled.
- EC2 uses an IAM instance profile.
- HTTP access is configured through the security group.

## 12. Cleanup

When the infrastructure is no longer required, review the Terraform plan before destroying resources.

From an appropriately configured Terraform environment, use:

```bash
terraform destroy
```

**Important:** This removes managed infrastructure. Back up any required data and confirm the resources and remote state before proceeding.

---

## 13. Conclusion

This project demonstrates Infrastructure as Code and CI/CD automation using Terraform, AWS, and GitHub Actions.

It successfully provisions AWS infrastructure, uses OIDC-based authentication, manages remote Terraform state, and deploys and validates a web application through an automated workflow.
