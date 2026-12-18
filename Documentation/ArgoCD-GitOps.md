# ArgoCD GitOps

## Purpose

ArgoCD continuously monitors the Git repository and synchronizes the Kubernetes manifests with the desired application state.

## Application Configuration

- Application name: ivolve-application
- ArgoCD namespace: argocd
- Git repository: CloudDevOpsProject
- Branch: main
- Manifest path: Kubernetes/
- Target namespace: ivolve

## Synchronization Policy

- Automated sync: enabled.
- Self-heal: enabled.
- Prune: enabled. Resources removed from Git may be deleted from the cluster.
- CreateNamespace: false. The target namespace must exist before synchronization.

## Deployment

Apply the Application manifest after ArgoCD is installed and the Kubernetes cluster is available:

```bash
kubectl apply -f ArgoCD/application.yaml
kubectl get applications -n argocd
```

## Validation

This repository contains the GitOps configuration. Actual synchronization requires a running Kubernetes cluster, an installed ArgoCD instance, and access to the Git repository.
