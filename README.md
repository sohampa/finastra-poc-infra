# Finastra poc Terraform Infrastructure

This directory contains the Terraform configuration for deploying the application infrastructure on AWS EKS.

## 📁 File Structure

```
terraform-organized/
├── main.tf                    # Primary infrastructure (VPC, EKS)
├── variables.tf               # Input variables
├── outputs.tf                 # Output values
├── versions.tf                # Provider requirements and configurations
├── locals.tf                  # Local values and data sources
├── security.tf                # Security groups and rules
├── addons.tf                  # EKS add-ons (NGINX, cert-manager)
├── argocd.tf                  # ArgoCD installation
└── README.md                  # This file
```

## 🚀 Quick Start

### 1. Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.0 installed
- kubectl installed

### 2. Configuration

You can use Terraform workspaces and separate tfvars files for different environments (dev, qa):

```bash
# Create and select a workspace for dev
terraform workspace new dev
terraform workspace select dev

# Use the dev.tfvars file
terraform apply -var-file=dev.tfvars --auto-approve

# Create and select a workspace for qa
terraform workspace new qa
terraform workspace select qa

# Use the qa.tfvars file
terraform apply -var-file=qa.tfvars --auto-approve
```


## 🔧 Customization

### Variables

You can customize variables for each environment in the corresponding tfvars file (`dev.tfvars`, `qa.tfvars`). Example:

```hcl
# dev.tfvars
aws_region                = "us-east-1"
cluster_name              = "finastra-eks-dev"
environment               = "dev"
kubernetes_version        = "1.33"
vpc_cidr                  = "10.0.0.0/16"
enable_single_nat_gateway = true
enable_monitoring         = false

# qa.tfvars
aws_region                = "us-east-1"
cluster_name              = "finastra-eks-qa"
environment               = "qa"
kubernetes_version        = "1.33"
vpc_cidr                  = "10.1.0.0/16"
enable_single_nat_gateway = true
enable_monitoring         = true
```
