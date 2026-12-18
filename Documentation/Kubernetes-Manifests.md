# Kubernetes Manifests

## Components
- Namespace: ivolve
- ConfigMap: ivolve-config for application configuration
- Secret: ivolve-secrets for database credentials and frontend session secret
- MySQL: StatefulSet with persistent 5Gi volumeClaimTemplate
- MySQL Services: ClusterIP service (`mysql`) and Headless Service (`mysql-headless`)
- StorageClass: gp3 using the AWS EBS CSI provisioner
- Application Deployments: auth-service, roadmap-service, frontend
- Application Services: internal ClusterIP endpoints
- Frontend Ingress: NGINX Ingress, host `clouddevops.local`

## Configuration
Copy `Kubernetes/configs/secret.env.example` to `Kubernetes/configs/secret.env`.
Replace all placeholder values with strong credentials.
The real `secret.env` file must never be committed.

Replace placeholder ECR image references in the application Deployments before deployment.

The EKS cluster must have the AWS EBS CSI Driver installed and configured for the `gp3` StorageClass.
The cluster must also have an NGINX Ingress Controller installed for the frontend Ingress.

## Deployment
Create the namespace:

`kubectl apply -f Kubernetes/namespace.yaml`

Create or update the Secret from the private environment file:

`kubectl create secret generic ivolve-secrets -n ivolve --from-env-file=Kubernetes/configs/secret.env --dry-run=client -o yaml | kubectl apply -f -`

Apply the remaining resources:

`kubectl apply -k Kubernetes/`

## Verification
- `kubectl get deployments,statefulsets,services -n ivolve`
- `kubectl get pods -n ivolve`
- `kubectl get pvc -n ivolve`
- `kubectl get configmap,secret -n ivolve`
- `kubectl get storageclass`
- `kubectl get ingress -n ivolve`
- `kubectl rollout status statefulset/mysql -n ivolve`

## Security Notes
Kubernetes Secrets are base64-encoded by default; base64 encoding is not encryption.
Never commit real credentials. Restrict Secret access with RBAC and enable encryption at rest.

## Validation Status
The manifests were rendered successfully using:

`kubectl kustomize Kubernetes/`

This confirms local Kustomize rendering only. No Kubernetes cluster deployment is claimed.
Actual deployment requires a configured EKS cluster, EBS CSI Driver, NGINX Ingress Controller, valid ECR image references, and the Kubernetes Secret.
