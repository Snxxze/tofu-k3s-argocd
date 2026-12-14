module "argocd" {
  source = "../../modules/argocd"

  namespace     = "argocd"
  chart_version = "7.7.10"
}