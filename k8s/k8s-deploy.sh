#!/bin/bash

# Kubernetes deployment script
# Usage: ./k8s-deploy.sh [dockerhub-username]

# Default Docker Hub username (replace with your actual username)
DOCKER_USERNAME=${1:-"yourdockerhubusername"}

echo "🚀 Deploying Library Management System to Kubernetes..."

# Update the deployment file with the correct Docker Hub username
sed -i.bak "s/YOUR_DOCKERHUB_USERNAME/${DOCKER_USERNAME}/g" k8s/app-deployment.yaml

# Apply all manifests in order
echo "📦 Creating namespace..."
kubectl apply -f k8s/namespace.yaml

echo "🗄️ Deploying MySQL..."
kubectl apply -f k8s/mysql-pvc.yaml
kubectl apply -f k8s/mysql-deployment.yaml
kubectl apply -f k8s/mysql-service.yaml

echo "⚙️ Creating application configuration..."
kubectl apply -f k8s/app-configmap.yaml

echo "🚀 Deploying application..."
kubectl apply -f k8s/app-deployment.yaml
kubectl apply -f k8s/app-service.yaml

echo "🌐 Setting up ingress..."
kubectl apply -f k8s/ingress.yaml

echo "⏳ Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/mysql -n library-management
kubectl wait --for=condition=available --timeout=300s deployment/library-management-app -n library-management

echo "✅ Deployment completed!"
echo ""
echo "📋 Status:"
kubectl get pods -n library-management
kubectl get services -n library-management
kubectl get ingress -n library-management

echo ""
echo "🌐 Access the application at:"
echo "   LoadBalancer: kubectl get svc library-management-service -n library-management"
echo "   Ingress: http://library-management.local (if ingress controller is configured)"
