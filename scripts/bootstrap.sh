#!/usr/bin/env bash
set -euo pipefail

echo "=== Step 1: Provisioning Argo CD via OpenTofu ==="
cd tofu/environments/local
tofu init
tofu apply -auto-approve
cd ../../..

echo "=== Step 2: Waiting for Argo CD Server to be ready ==="
kubectl rollout status deployment/argocd-server -n argocd --timeout=300s

echo "=== Step 3: Applying Argo CD Root Application (App-of-Apps) ==="
kubectl apply -f deploy/argocd/root-app.yaml

echo "=== Step 4: Bootstrap Complete! ==="
echo "Argo CD UI: http://argocd.local"
echo -n "Initial Admin Password: "
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d
echo ""