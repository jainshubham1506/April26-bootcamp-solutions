variable "dockerhub_username" {
  description = "Docker Hub username/namespace to push images under"
  type        = string
}

variable "dockerhub_password" {
  description = "Docker Hub password or access token"
  type        = string
  sensitive   = true
}

variable "app_src_path" {
  description = "Path to the cloned 3-tier-app 'src' directory (containing frontend/ and backend/)"
  type        = string
  default     = "../../April26-bootcamp/Kubernetes-world/3-tier-app/src"
}

variable "cluster_name" {
  description = "Name of the kind cluster"
  type        = string
  default     = "devops-3tier"
}

variable "argocd_app_repo_url" {
  description = "Git URL of the repo containing k8s/ (the ArgoCD Application source) — this repo, pushed to your own remote"
  type        = string
}

variable "argocd_app_repo_revision" {
  description = "Branch/tag ArgoCD should track"
  type        = string
  default     = "main"
}

variable "pg_app_password" {
  description = "Password for the appuser Postgres role (CNPG bootstrap secret)"
  type        = string
  sensitive   = true
}
