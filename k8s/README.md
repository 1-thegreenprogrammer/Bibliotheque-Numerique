# Kubernetes Deployment for Library Management System

## Prerequisites

1. **Docker Hub Account**: Push your image to Docker Hub first
2. **Kubernetes Cluster**: Minikube, Docker Desktop K8s, or cloud provider
3. **kubectl**: Kubernetes CLI installed and configured
4. **Ingress Controller**: Optional, for external access via hostname

## Quick Start

### 1. Build and Push Docker Image

```bash
# Build and push to Docker Hub
./build-and-push.sh yourdockerhubusername
```

### 2. Create Docker Hub Secret (if using private registry)

```bash
kubectl create secret docker-registry docker-hub-secret \
  --docker-server=https://index.docker.io/v1/ \
  --docker-username=yourdockerhubusername \
  --docker-password=yourdockerhubpassword \
  --docker-email=youremail@example.com \
  -n library-management
```

### 3. Deploy to Kubernetes

```bash
# Deploy the application
./k8s/k8s-deploy.sh yourdockerhubusername
```

### 4. Access the Application

```bash
# Check the status
kubectl get pods -n library-management
kubectl get services -n library-management

# Get the LoadBalancer IP (if using cloud provider)
kubectl get svc library-management-service -n library-management

# Or use port-forward for local testing
kubectl port-forward svc/library-management-service 8080:80 -n library-management
```

## Manifest Files

- **`namespace.yaml`** - Creates the `library-management` namespace
- **`mysql-pvc.yaml`** - Persistent volume claim for MySQL data
- **`mysql-deployment.yaml`** - MySQL database deployment
- **`mysql-service.yaml`** - Internal MySQL service
- **`app-configmap.yaml`** - Application configuration
- **`app-deployment.yaml`** - Library management app deployment
- **`app-service.yaml`** - Application service (LoadBalancer)
- **`ingress.yaml`** - Ingress for external access (optional)

## Configuration

### Database
- **Host**: `mysql-service` (internal K8s service)
- **Database**: `library_db`
- **Username**: `libraryuser`
- **Password**: `librarypass`

### Application
- **Replicas**: 2 (can be scaled)
- **Port**: 8080
- **Resources**: 512Mi-1Gi memory, 500m-1000m CPU

## Cleanup

```bash
# Remove all Kubernetes resources
./k8s/k8s-cleanup.sh
```

## Troubleshooting

### Check Pod Logs
```bash
kubectl logs -f deployment/library-management-app -n library-management
kubectl logs -f deployment/mysql -n library-management
```

### Debug Connection Issues
```bash
# Test database connection from app pod
kubectl exec -it deployment/library-management-app -n library-management -- nc -zv mysql-service 3306
```

### Scale Application
```bash
# Scale to 3 replicas
kubectl scale deployment library-management-app --replicas=3 -n library-management
```

## Production Considerations

1. **Secrets Management**: Use Kubernetes Secrets instead of plain text passwords
2. **Resource Limits**: Adjust resource requests/limits based on your cluster
3. **Monitoring**: Add health checks, metrics, and logging
4. **Backup**: Implement MySQL backup strategy
5. **SSL/TLS**: Configure HTTPS for production
6. **Network Policies**: Implement network security policies
