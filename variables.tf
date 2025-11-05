# =============================================================================
# INPUT VARIABLES
# =============================================================================

variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "finastra-eks-cluster"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "kubernetes_version" {
  description = "Kubernetes version for EKS cluster"
  type        = string
  default     = "1.33"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}
variable "enable_single_nat_gateway" {
  description = "Use single NAT gateway to reduce costs (not recommended for production)"
  type        = bool
  default     = true
}

variable "enable_monitoring" {
  description = "Enable monitoring stack (Prometheus, Grafana)"
  type        = bool
  default     = false
}

#############################
# Environment Configuration #
#############################


##########################
# RDS Common Parameters  #
##########################

variable "db_engine_version" {
  description = "MySQL engine version"
  type        = string
  default     = "8.0"
}

variable "db_instance_class" {
  description = "Instance type for the RDS instances"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Allocated storage in GB"
  type        = number
  default     = 20
}

variable "multi_az" {
  description = "Enable Multi-AZ deployment"
  type        = bool
  default     = false
}

variable "publicly_accessible" {
  description = "Should the DB be publicly accessible"
  type        = bool
  default     = false
}

##########################
# Networking Parameters  #
##########################


##########################
# Application DB Params  #
##########################

variable "movie_db_name" {
  description = "Movie DB name"
  type        = string
}

variable "movie_db_username" {
  description = "Movie DB username"
  type        = string
}

variable "movie_db_password" {
  description = "Movie DB password"
  type        = string
  sensitive   = true
}

##########################
# Analytics DB Params    #
##########################

variable "review_db_name" {
  description = "Review DB name"
  type        = string
}

variable "review_db_username" {
  description = "Review DB username"
  type        = string
}

variable "review_db_password" {
  description = "Review DB password"
  type        = string
  sensitive   = true
}
