#!/bin/bash
set -e

echo "Creating argocd namespace..."
kubectl create namespace argocd || true

echo "Installing Lightweight ArgoCD Core..."
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/core-install.yaml

echo "ArgoCD Core successfully deployed!"
echo "Check pods status:"
kubectl get pods -n argocd