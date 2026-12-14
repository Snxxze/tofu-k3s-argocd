# System Architecture

## 1. Overview
This repository implements an end-to-end GitOps pipeline for a Go microservice running on a local **k3s** Kubernetes cluster, provisioned with **OpenTofu**, packaged via **GitHub Actions** to **GHCR**, and continuously reconciled by **Argo CD** using the **App-of-Apps** pattern and **Kustomize**.

## 2. End-to-End Workflow
1. **Provisioning (OpenTofu):** `tofu/environments/local` deploys Argo CD into the `argocd` namespace via Helm and exposes it through Traefik (`argocd.local`).
2. **Continuous Integration (GitHub Actions):** Pushing changes inside `app/` to `main` triggers unit tests, builds a multi-stage container image, pushes it to `ghcr.io` tagged with the short commit SHA, and updates `deploy/kubernetes/overlays/dev/kustomization.yaml`.
3. **Continuous Delivery (Argo CD):**
   - `root-app` manages the `applications` `AppProject` and child `Application` manifests.
   - `my-app-dev` automatically syncs changes from `overlays/dev` into the `dev` namespace.
   - `my-app-prod` syncs `overlays/prod` into the `prod` namespace (3 replicas) once promoted via `scripts/promote-prod.sh`.

## 3. Routing & Environments

| Application | Environment / Namespace | Local Domain | Replicas |
| :--- | :--- | :--- | :--- |
| **Argo CD UI** | `argocd` | `http://argocd.local` | 1 |
| **whoami** | `default` | `http://whoami.local` | 1 |
| **my-app (Dev)** | `dev` | `http://myapp-dev.local` | 1 |
| **my-app (Prod)** | `prod` | `http://myapp.local` | 3 |