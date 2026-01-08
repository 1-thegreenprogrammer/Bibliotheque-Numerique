#!/bin/bash

# Build and push script for Docker Hub
# Usage: ./build-and-push.sh [dockerhub-username]

# Default Docker Hub username (replace with your actual username)
DOCKER_USERNAME=${1:-"yourdockerhubusername"}

# Image name
IMAGE_NAME="library-management-system"

# Full image tag
IMAGE_TAG="${DOCKER_USERNAME}/${IMAGE_NAME}:latest"

echo "Building Docker image: ${IMAGE_TAG}"

# Build the Docker image
docker build -t ${IMAGE_TAG} .

if [ $? -eq 0 ]; then
    echo "✅ Docker image built successfully!"
    
    echo "Pushing Docker image to Docker Hub: ${IMAGE_TAG}"
    
    # Push to Docker Hub
    docker push ${IMAGE_TAG}
    
    if [ $? -eq 0 ]; then
        echo "✅ Docker image pushed successfully to Docker Hub!"
        echo "🚀 You can now pull and run this image with:"
        echo "   docker pull ${IMAGE_TAG}"
        echo "   docker run -p 8080:8080 ${IMAGE_TAG}"
    else
        echo "❌ Failed to push Docker image to Docker Hub"
        echo "Make sure you're logged in to Docker Hub with: docker login"
        exit 1
    fi
else
    echo "❌ Failed to build Docker image"
    exit 1
fi
