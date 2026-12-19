# ContentSphere – Infrastructure as Code Project

## Project Overview

ContentSphere is an Infrastructure as Code (IaC) project that demonstrates how cloud infrastructure can be provisioned, managed, and automated using three different technologies:

- Terraform
- AWS CloudFormation
- AWS Cloud Development Kit (CDK)

The project provisions AWS resources such as Virtual Private Cloud (VPC), public subnets, EC2 instances, Security Groups, Elastic IP addresses, and S3 buckets.

## Project Objectives

- Automate AWS infrastructure provisioning.
- Understand Infrastructure as Code concepts.
- Deploy infrastructure using Terraform.
- Create infrastructure using AWS CloudFormation templates.
- Provision AWS resources using TypeScript and AWS CDK.
- Manage Terraform state and detect infrastructure drift.
- Compare different IaC technologies.

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure provisioning |
| AWS CloudFormation | Template-based infrastructure deployment |
| AWS CDK | Infrastructure provisioning using TypeScript |
| Ubuntu Linux | Management environment |
| Git | Version control |
| GitHub | Source code repository |
| Nginx | Web server |

## AWS Resources Created

- Amazon VPC
- Public Subnet
- Internet Gateway
- Route Table
- Security Group
- Amazon EC2 Instance
- Elastic IP
- Amazon S3 Bucket

## Project Structure

```text
ContentSphere-Terraform-Infrastructure/
│
├── cdk/                    # AWS CDK TypeScript project
│   ├── bin/
│   ├── lib/
│   ├── package.json
│   └── tsconfig.json
│
├── cloudformation/         # CloudFormation YAML templates
│
├── documentation/          # Project documentation
│
├── modules/                # Reusable Terraform modules
│
├── screenshots/            # Project screenshots
│
├── main.tf                 # Main Terraform configuration
├── provider.tf             # AWS provider configuration
├── variables.tf            # Terraform variables
├── outputs.tf              # Terraform outputs
├── terraform.tfvars.example
├── .gitignore
└── README.md
```

## 1. Terraform Deployment

Terraform is used to provision and manage AWS infrastructure through declarative configuration files.

### Commands

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Format configuration:

```bash
terraform fmt -recursive
```

Preview infrastructure changes:

```bash
terraform plan
```

Deploy infrastructure:

```bash
terraform apply
```

Check deployed resources:

```bash
terraform state list
```

Check infrastructure drift:

```bash
terraform plan
```

## 2. AWS CloudFormation Deployment

AWS CloudFormation provisions AWS resources using YAML-based infrastructure templates.

### Validate Template

```bash
aws cloudformation validate-template \
  --template-body file://cloudformation/contentsphere-stack.yaml \
  --region ap-south-1
```

### Deploy Stack

```bash
aws cloudformation deploy \
  --template-file cloudformation/contentsphere-stack.yaml \
  --stack-name ContentSphere-CloudFormation \
  --capabilities CAPABILITY_IAM \
  --region ap-south-1
```

### Check Stack

```bash
aws cloudformation describe-stacks \
  --stack-name ContentSphere-CloudFormation \
  --region ap-south-1
```

## 3. AWS CDK Deployment

AWS CDK allows infrastructure to be defined using programming languages such as TypeScript.

### Navigate to CDK Directory

```bash
cd cdk
```

### Install Dependencies

```bash
npm install
```

### Build Project

```bash
npm run build
```

### Synthesize CloudFormation Template

```bash
npx cdk synth
```

### Bootstrap CDK Environment

```bash
npx cdk bootstrap aws://ACCOUNT_ID/ap-south-1
```

### Deploy Infrastructure

```bash
npx cdk deploy
```

### Destroy CDK Stack

```bash
npx cdk destroy
```

## Region

AWS Region: `ap-south-1` (Asia Pacific – Mumbai)

## Deployment Results

The project successfully provisioned AWS infrastructure using all three IaC technologies.

A simple Nginx website was deployed on EC2 to verify successful infrastructure provisioning.

**Website content:**

- ContentSphere
- Infrastructure Provisioned using Terraform / AWS CDK

## Key Learnings

- Infrastructure as Code fundamentals.
- AWS networking and compute services.
- Terraform modules and state management.
- Infrastructure drift detection.
- AWS CloudFormation stack management.
- AWS CDK with TypeScript.
- Git and GitHub version control.
- Automated and repeatable cloud infrastructure deployment.

## Author

**Sumeetra Swain**

GitHub: [Vsumeetra](https://github.com/Vsumeetra)

---

*This project was developed as part of the IT Vedant Infrastructure as Code Mini Project.*
