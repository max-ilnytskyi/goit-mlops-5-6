variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile used by Terraform."
  type        = string
  default     = "terraform"
}

variable "project_name" {
  description = "Project name used for naming AWS resources."
  type        = string
  default     = "eks-vpc-cluster"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "dev"
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
  default     = "eks-vpc-cluster-dev"
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.33"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Availability zones for the VPC."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "private_subnets" {
  description = "Private subnet CIDR blocks."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_subnets" {
  description = "Public subnet CIDR blocks."
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}

variable "node_instance_types" {
  description = "Instance types for EKS managed node groups."
  type        = list(string)
  default     = ["t3.medium"]
}

variable "argocd_namespace" {
  description = "Namespace where ArgoCD will be installed."
  type        = string
  default     = "infra-tools"
}

variable "argocd_chart_version" {
  description = "Version of the ArgoCD Helm chart."
  type        = string
  default     = "9.5.17"
}