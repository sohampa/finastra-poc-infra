# Retail Store Terraform Infrastructure

This directory contains the Terraform configuration for deploying the retail store application infrastructure on AWS EKS.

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

**Note**: The cluster name will automatically have a random 4-character suffix added (e.g., `retail-store-a1b2`) to prevent resource conflicts and ensure uniqueness.

### 3. Deploy Infrastructure

You can deploy in two phases for better control:

#### Phase 1: Deploy EKS Cluster Only
```bash
# Initialize Terraform
terraform init

# Deploy only the EKS cluster and VPC
terraform apply -target=module.finastra_eks -target=module.vpc --auto-approve
```

#### Phase 2: Deploy Add-ons and ArgoCD
```bash
# Get the actual cluster name (with suffix)
terraform output cluster_name

# Update kubeconfig to access the cluster (use the output from above)
aws eks update-kubeconfig --region <aws region> --name <cluster-name-with-suffix>

# Deploy the remaining components
terraform apply --auto-approve
```

#### Single Phase Deployment (Alternative)
```bash
# Initialize Terraform
terraform init

# Review the plan
terraform plan

# Apply the complete configuration
terraform apply
```

### 4. Configure kubectl

```bash
# Update kubeconfig (replace with your region and cluster name)
aws eks update-kubeconfig --region us-west-2 --name retail-store
```

### 5. Access ArgoCD

```bash
# Get ArgoCD admin password
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d

# Port-forward to ArgoCD server
kubectl port-forward svc/argocd-server -n argocd 8080:443

# Open browser to https://localhost:8080
# Username: admin
# Password: (from step 1)
```

## 📋 What Gets Deployed

### Core Infrastructure
- **VPC** with public and private subnets across 3 AZs
- **EKS Cluster** with Auto Mode enabled
- **Security Groups** with appropriate rules

### Add-ons
- **NGINX Ingress Controller** for load balancing
- **Cert Manager** for SSL certificate management
- **ArgoCD** for GitOps deployment

### Applications (via ArgoCD)
- Retail Store microservices (UI, Catalog, Cart, Orders, Checkout)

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

### Conflict Prevention

This configuration automatically prevents resource conflicts by:
- Adding a random 4-character suffix to cluster names
- Using unique KMS key aliases
- Ensuring resource names don't collide with previous deployments

### Adding More Add-ons

Edit `addons.tf` to enable additional EKS add-ons:

```hcl
# Enable AWS Load Balancer Controller
enable_aws_load_balancer_controller = true

# Enable monitoring stack
enable_kube_prometheus_stack = true
```

## 🏗️ Architecture

```
Internet
    │
    ▼
┌─────────────────┐
│   ALB/NLB       │
│  (via NGINX)    │
└─────────────────┘
    │
    ▼
┌─────────────────┐
│   EKS Cluster   │
│  (Auto Mode)    │
│                 │
│  ┌───────────┐  │
│  │  Retail   │  │
│  │   Store   │  │
│  │   Apps    │  │
│  └───────────┘  │
│                 │
│  ┌───────────┐  │
│  │  ArgoCD   │  │
│  └───────────┘  │
└─────────────────┘
```

## 🏁 Running Terraform with Workspaces

Follow these steps to run Terraform scripts for different environments using workspaces:

### 1. Initialize Terraform
```bash
terraform init
```

### 2. Create and Select a Workspace
- For development:
  ```bash
  terraform workspace new dev
  terraform workspace select dev
  ```
- For QA:
  ```bash
  terraform workspace new qa
  terraform workspace select qa
  ```

### 3. Apply the Environment-Specific Configuration
- For development:
  ```bash
  terraform apply -var-file="dev.tfvars" --auto-approve
  ```
- For QA:
  ```bash
  terraform apply -var-file=qa.tfvars --auto-approve
  ```

### 4. (Optional) List Workspaces
```bash
terraform workspace list
```

### 5. (Optional) Switch Between Workspaces
```bash
terraform workspace select <workspace-name>
```

This approach keeps your environments isolated and makes it easy to manage multiple deployments.

## 🧹 Cleanup

To destroy all resources:

```bash
terraform destroy
```

**Note**: This will delete all resources including the EKS cluster and VPC. Make sure to backup any important data first.

