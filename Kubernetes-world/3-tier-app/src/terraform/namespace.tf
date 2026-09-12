resource "kubernetes_namespace" "app" {
  metadata {
    name = "three-tier-app"
  }
  depends_on = [kind_cluster.this]
}

# The CNPG Cluster CR (deployed via ArgoCD/GitOps, see k8s/cnpg/cnpg-cluster.yaml)
# references this secret by name for its bootstrap owner credentials. Keeping
# the actual secret value in Terraform state (or better, a proper secrets
# backend) instead of committed in git is the point of splitting it out here.
resource "kubernetes_secret" "pg_app_credentials" {
  metadata {
    name      = "pg-app-credentials"
    namespace = kubernetes_namespace.app.metadata[0].name
  }
  type = "kubernetes.io/basic-auth"

  data = {
    username = "appuser"
    password = var.pg_app_password
  }
}
