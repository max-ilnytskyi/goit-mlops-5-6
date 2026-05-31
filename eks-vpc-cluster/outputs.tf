output "vpc_id" {
  description = "VPC ID."
  value       = module.vpc.vpc_id
}

output "private_subnets" {
  description = "Private subnet IDs."
  value       = module.vpc.private_subnets
}

output "public_subnets" {
  description = "Public subnet IDs."
  value       = module.vpc.public_subnets
}

output "eks_cluster_name" {
  description = "EKS cluster name."
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster endpoint."
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_security_group_id" {
  description = "EKS cluster security group ID."
  value       = module.eks.cluster_security_group_id
}

output "eks_node_security_group_id" {
  description = "EKS node security group ID."
  value       = module.eks.node_security_group_id
}

output "argocd_namespace" {
  description = "Namespace where ArgoCD is installed."
  value       = module.argocd.namespace
}

output "argocd_release_name" {
  description = "ArgoCD Helm release name."
  value       = module.argocd.release_name
}

output "argocd_port_forward_command" {
  description = "Command for opening the ArgoCD UI locally."
  value       = "kubectl port-forward svc/argocd-server -n ${module.argocd.namespace} 8080:443"
}