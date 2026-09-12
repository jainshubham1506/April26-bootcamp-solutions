terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kind = {
      source  = "tehcyx/kind"
      version = "~> 0.7"
    }
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.31"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.14"
    }
    kubectl = {
      # raw-manifest apply — needed for CRDs (CNPG Cluster, ArgoCD Application)
      # created in the same apply as the operator/chart that registers them,
      # which the native kubernetes_manifest resource can't handle cleanly.
      source  = "gavinbunney/kubectl"
      version = "~> 1.14"
    }
  }
}

provider "docker" {
  registry_auth {
    address  = "registry-1.docker.io"
    username = var.dockerhub_username
    password = var.dockerhub_password
  }
}
