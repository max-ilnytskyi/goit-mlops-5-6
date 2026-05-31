resource "kubernetes_namespace_v1" "infra_tools" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = var.chart_version
  namespace  = kubernetes_namespace_v1.infra_tools.metadata[0].name

  values = [
    file("${path.module}/values/argocd-values.yaml")
  ]

  create_namespace = false
  wait             = true
  timeout          = 600
  cleanup_on_fail  = true

  depends_on = [
    kubernetes_namespace_v1.infra_tools
  ]
}