# These providers are configured from kind_cluster.this's own output attributes
# rather than a static kubeconfig file, so `terraform apply` can create the
# cluster and configure everything else against it in one run. If Terraform
# complains about the provider not being configured on the very first apply
# (a known quirk with providers that depend on a resource created in the same
# config), just run `terraform apply` a second time — the cluster will already
# exist and the rest will proceed normally.

provider "kubernetes" {
  host                   = kind_cluster.this.endpoint
  client_certificate     = kind_cluster.this.client_certificate
  client_key             = kind_cluster.this.client_key
  cluster_ca_certificate = kind_cluster.this.cluster_ca_certificate
}

provider "helm" {
  kubernetes {
    host                   = kind_cluster.this.endpoint
    client_certificate     = kind_cluster.this.client_certificate
    client_key             = kind_cluster.this.client_key
    cluster_ca_certificate = kind_cluster.this.cluster_ca_certificate
  }
}

provider "kubectl" {
  host                   = kind_cluster.this.endpoint
  client_certificate     = kind_cluster.this.client_certificate
  client_key             = kind_cluster.this.client_key
  cluster_ca_certificate = kind_cluster.this.cluster_ca_certificate
  load_config_file       = false
}
