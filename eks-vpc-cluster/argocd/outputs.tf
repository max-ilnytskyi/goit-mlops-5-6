output "namespace" {
  description = "Namespace where ArgoCD is installed."
  value       = kubernetes_namespace_v1.infra_tools.metadata[0].name
}

output "release_name" {
  description = "ArgoCD Helm release name."
  value       = helm_release.argocd.name
}