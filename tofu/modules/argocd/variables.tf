variable "namespace" {
  description = "Kubernetes namespace to deploy Argo CD into"
  type        = string
  default     = "argocd"
}

variable "chart_version" {
  description = "Helm chart version for argo-cd"
  type        = string
  default     = "7.7.10"
}