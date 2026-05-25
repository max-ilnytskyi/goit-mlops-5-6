variable "project_name" {
  description = "Project name used for naming AWS resources."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "dev"
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the EKS cluster."
  type        = string
  default     = null
}

variable "private_subnets" {
  description = "Private subnet IDs for the EKS cluster."
  type        = list(string)
  default     = null
}

variable "use_remote_state" {
  description = "Whether to read VPC outputs from terraform_remote_state."
  type        = bool
  default     = false
}

variable "vpc_remote_state_bucket" {
  description = "S3 bucket with VPC Terraform state."
  type        = string
  default     = null
}

variable "vpc_remote_state_key" {
  description = "S3 key for VPC Terraform state."
  type        = string
  default     = null
}

variable "vpc_remote_state_region" {
  description = "AWS region for VPC Terraform state bucket."
  type        = string
  default     = "us-east-1"
}

variable "node_instance_types" {
  description = "Instance types for EKS managed node groups."
  type        = list(string)
  default     = ["t3.micro"]
}