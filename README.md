# tofu-k3s-argocd

GitOps Monorepo starter combining **Go**, **Kustomize**, **Argo CD (App-of-Apps)**, **OpenTofu**, and **GitHub Actions** on local **k3s**.

## Prerequisites
- Local **k3s** cluster with **Traefik** ingress controller enabled
- `kubectl`, `tofu` (OpenTofu >= 1.6), `go` (>= 1.23), and `make`
- GitHub Container Registry (GHCR) visibility set to **Public** (or an imagePullSecret configured)

## Quick Start

1. **Map local domains** in `/etc/hosts` (replace `<NODE_IP>` with your k3s VM IP):
   ```text
   <NODE_IP> argocd.local whoami.local myapp-dev.local myapp.local
   ```

2. **Bootstrap Argo CD and App-of-Apps:**
   ```bash
   make bootstrap
   ```

3. **Verify rendered manifests (optional):**
   ```bash
   make render-dev
   make render-prod
   ```

4. **Promote Dev image tag to Prod:**
   ```bash
   make promote
   ```

## Documentation
See [docs/architecture.md](docs/architecture.md) for detailed pipeline flow and environment routing.