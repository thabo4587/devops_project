#!/usr/bin/env bash
set -euo pipefail

# Configuration — change these if you want to push to Docker Hub / GHCR / etc.
IMAGE_NAME="flask-demo"
IMAGE_TAG="latest"
FULL_IMAGE="${IMAGE_NAME}:${IMAGE_TAG}"

# If you want to push → uncomment and fill in
# REGISTRY="docker.io/yourusername"
# FULL_IMAGE="${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}"

echo "======================================"
echo "  Thabo's Flask → Docker → K8s Demo  "
echo "======================================"

# 1. Build the image
echo "→ Building Docker image: ${FULL_IMAGE}"
docker build -t "${FULL_IMAGE}" .

# Optional: push (uncomment if needed)
# echo "→ Pushing image to registry..."
# docker push "${FULL_IMAGE}"

echo "→ Image ready: ${FULL_IMAGE}"

# 2. Make sure Minikube is running (and using local Docker daemon)
if ! minikube status >/dev/null 2>&1; then
    echo "→ Starting Minikube..."
    minikube start --driver=docker
fi

# Important for local images (tells Minikube to use images from local Docker)
eval $(minikube docker-env)

# 3. (Re-)apply Kubernetes manifests
echo "→ Applying Kubernetes manifests..."
kubectl apply -f k8s.yaml

# 4. Wait until pods are ready
echo "→ Waiting for pods to be ready (up to 60s)..."
kubectl wait --for=condition=ready pod -l app=flask --timeout=60s

echo "======================================"
echo "🎉 Deployment finished!"
echo ""

# 5. Show status
kubectl get pods -l app=flask
echo ""
kubectl get svc flask-service

echo ""
echo "To open the app in browser:"
echo "  minikube service flask-service --url"
echo ""
echo "Or port-forward (in another terminal):"
echo "  kubectl port-forward svc/flask-service 5000:80"
echo "  → then open http://localhost:5000"
echo ""
echo "Clean up when done:"
echo "  kubectl delete -f k8s.yaml"
echo "  minikube stop   # optional"