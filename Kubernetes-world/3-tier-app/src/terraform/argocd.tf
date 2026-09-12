resource "kubernetes_namespace" "argocd" {
  metadata {
    name = "argocd"
  }
  depends_on = [kind_cluster.this]
}

resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  version    = "7.7.7"

  # NodePort so it's reachable on the host without a separate port-forward,
  # matching the extra_port_mappings on the kind control-plane node.
  set {
    name  = "server.service.type"
    value = "NodePort"
  }
  set {
    name  = "server.service.nodePortHttp"
    value = "30081"
  }
  set {
    name  = "configs.params.server\\.insecure"
    value = "true"
  }

  wait = true
}

# The Application CRD only exists once the argo-cd chart above has installed
# its CRDs — kubectl_manifest applies raw against the API server without
# needing the CRD schema at plan time, so it tolerates that same-apply ordering.
resource "kubectl_manifest" "three_tier_app" {
  yaml_body = <<-YAML
    apiVersion: argoproj.io/v1alpha1
    kind: Application
    metadata:
      name: three-tier-app
      namespace: ${kubernetes_namespace.argocd.metadata[0].name}
    spec:
      project: default
      source:
        repoURL: ${var.argocd_app_repo_url}
        targetRevision: ${var.argocd_app_repo_revision}
        path: k8s
        directory:
          recurse: true
      destination:
        server: https://kubernetes.default.svc
        namespace: ${kubernetes_namespace.app.metadata[0].name}
      syncPolicy:
        automated:
          prune: true
          selfHeal: true
        syncOptions:
          - CreateNamespace=true
  YAML

  depends_on = [helm_release.argocd, kubernetes_namespace.app]
}

# Decode the auto-generated initial admin password for convenience.
data "kubernetes_secret" "argocd_admin_password" {
  metadata {
    name      = "argocd-initial-admin-secret"
    namespace = kubernetes_namespace.argocd.metadata[0].name
  }
  depends_on = [helm_release.argocd]
}

output "argocd_initial_admin_password" {
  value     = data.kubernetes_secret.argocd_admin_password.data["password"]
  sensitive = true
}

output "argocd_url" {
  value = "http://localhost:30081"
}
