output "argocd_url" {
  description = "Local URL to access Argo CD Web UI"
  value       = "http://argocd.local"
}

output "get_initial_password_command" {
  description = "Command to retrieve the initial admin password for Argo CD"
  value       = "kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo"
}