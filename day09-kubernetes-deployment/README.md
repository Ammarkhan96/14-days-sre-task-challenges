
# Day 09 - Kubernetes Deployment & Scaling

## Objective
Deploy an Nginx application on Kubernetes and
practice pod management and horizontal scaling.

## Tools
- Kubernetes
- Minikube
- kubectl
- Docker
- Nginx

## Tasks Completed
- Created Kubernetes Deployment
- Deployed 2 Nginx pods
- Exposed application using NodePort Service
- Tested application using port-forward
- Scaled deployment from 2 to 4 replicas
- Checked pod status and application logs

## Commands
```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get deployments
kubectl get services
kubectl scale deployment sre-day09-app --replicas=4
kubectl logs POD_NAME
kubectl delete -f k8s/
```

## Result
Successfully deployed an Nginx application
on Kubernetes and practiced scaling and
basic application monitoring.

