#!/usr/bin/env bash
set -euo pipefail

DEV_FILE="deploy/kubernetes/overlays/dev/kustomization.yaml"
PROD_FILE="deploy/kubernetes/overlays/prod/kustomization.yaml"

CURRENT_DEV_TAG=$(grep "newTag:" "$DEV_FILE" | awk '{print $2}')

if [ -z "$CURRENT_DEV_TAG" ]; then
  echo "Error: Could not find newTag in $DEV_FILE"
  exit 1
fi

echo "=== Promoting Image Tag '$CURRENT_DEV_TAG' from Dev to Prod ==="

if [[ "$OSTYPE" == "darwin"* ]]; then
  sed -i '' "s/newTag: .*/newTag: $CURRENT_DEV_TAG/g" "$PROD_FILE"
else
  sed -i "s/newTag: .*/newTag: $CURRENT_DEV_TAG/g" "$PROD_FILE"
fi

echo "=== Committing and Pushing changes to Git ==="
git add "$PROD_FILE"
if git diff-index --quiet HEAD; then
  echo "No changes detected. Prod is already running tag '$CURRENT_DEV_TAG'."
else
  git commit -m "chore(release): promote image tag $CURRENT_DEV_TAG to prod"
  git push
  echo "=== Done! Argo CD will sync Prod to '$CURRENT_DEV_TAG' shortly. ==="
fi