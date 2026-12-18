# Kubernetes Manifests

## Components
- Namespace: ivolve
- ConfigMap: application configuration
- Secret: database credentials and frontend session secret
- MySQL: Deployment, ClusterIP Service, and 5Gi PVC
- Application Deployments: auth-service, roadmap-service, frontend
- Application Services: internal ClusterIP endpoints

## Configuration
Copy `Kubernetes/configs/secret.env.example` to `Kubernetes/configs/secret.env`.
Replace all placeholder values with strong credentials.
The real `secret.env` file must never be committed.
Replace placeholder ECR image references before deployment.
Ensure the cluster has a suitable default StorageClass for the PVC.

## Deployment
Create the namespace:
`kubectl apply -f Kubernetes/namespace.yaml`

Create the Secret from the private environment file:
`kubectl create secret generic ivolve-secrets -n ivolve --from-env-file=Kubernetes/configs/secret.env --dry-run=client -o yaml | kubectl apply -f -`

Apply the remaining resources:
`kubectl apply -k Kubernetes/`

## Verification
- `kubectl get all -n ivolve`
- `kubectl get pvc -n ivolve`
- `kubectl get configmap,secret -n ivolve`
- `kubectl rollout status deployment/mysql -n ivolve`

All application Services currently use ClusterIP.
Kubernetes Secrets are base64-encoded by default, not encrypted by that encoding.
Restrict Secret access with RBAC and enable encryption at rest.

## Validation Status
Manifests are prepared for local validation.
No Kubernetes cluster deployment is claimed at this stage.
