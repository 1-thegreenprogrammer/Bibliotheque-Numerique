#!/bin/bash

# Kubernetes cleanup script
echo "🧹 Cleaning up Library Management System from Kubernetes..."

# Delete all resources
echo "🗑️ Deleting ingress..."
kubectl delete -f k8s/ingress.yaml --ignore-not-found=true

echo "🗑️ Deleting application..."
kubectl delete -f k8s/app-service.yaml --ignore-not-found=true
kubectl delete -f k8s/app-deployment.yaml --ignore-not-found=true
kubectl delete -f k8s/app-configmap.yaml --ignore-not-found=true

echo "🗑️ Deleting MySQL..."
kubectl delete -f k8s/mysql-service.yaml --ignore-not-found=true
kubectl delete -f k8s/mysql-deployment.yaml --ignore-not-found=true
kubectl delete -f k8s/mysql-pvc.yaml --ignore-not-found=true

echo "🗑️ Deleting namespace..."
kubectl delete -f k8s/namespace.yaml --ignore-not-found=true

echo "✅ Cleanup completed!"
