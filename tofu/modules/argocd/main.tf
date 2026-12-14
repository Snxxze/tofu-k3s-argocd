resource "kubernetes_namespace" "argocd" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = var.chart_version
  namespace  = kubernetes_namespace.argocd.metadata[0].name

  # ปรับแต่งค่าตั้งค่าพื้นฐานสำหรับ Homelab/Local k3s
  set {
    name  = "server.service.type"
    value = "ClusterIP"
  }

  set {
    name  = "server.ingress.enabled"
    value = "true"
  }

  set {
    name  = "server.ingress.ingressClassName"
    value = "traefik"
  }

  set {
    name  = "server.ingress.hosts[0]"
    value = "argocd.local"
  }

  # ให้ Traefik เป็นตัวรับ Insecure หรือทำ TLS ข้างนอก
  set {
    name  = "server.extraArgs[0]"
    value = "--insecure"
  }
}