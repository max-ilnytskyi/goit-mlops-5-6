# EKS VPC Cluster with ArgoCD

Terraform project for creating an AWS VPC, an EKS cluster and deploying ArgoCD through Helm.

## Structure

```text
eks-vpc-cluster/
├── bootstrap/
├── vpc/
├── eks/
├── argocd/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tf
│   └── values/
│       └── argocd-values.yaml
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tf
├── backend.tf
└── README.md
```

## Requirements

* Terraform >= 1.5.0
* AWS CLI
* kubectl
* AWS profile: `terraform`
* AWS region: `us-east-1`

## AWS Profile

```bash
aws configure --profile terraform
aws sts get-caller-identity --profile terraform
```

## Terraform Backend

Backend resources are managed from the `bootstrap/` directory.

The root Terraform state is stored in S3:

```text
s3://mlops-lesson-5-6-tfstate-001/eks-vpc-cluster/terraform.tfstate
```

Create backend resources only if the S3 backend does not exist yet:

```bash
cd bootstrap
terraform init
terraform apply
cd ..
```

## Deploy Infrastructure

From the `eks-vpc-cluster` directory:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

This deployment creates the VPC, EKS cluster and installs ArgoCD as a Helm release in the `infra-tools` namespace.

## Connect to EKS

```bash
aws eks update-kubeconfig \
  --region us-east-1 \
  --name eks-vpc-cluster-dev \
  --profile terraform

kubectl get nodes
```

## Verify ArgoCD

```bash
kubectl get pods -n infra-tools
kubectl get svc -n infra-tools
```

The `argocd-server` service should have the `ClusterIP` type.

## Access ArgoCD UI

Forward the ArgoCD server port:

```bash
kubectl port-forward svc/argocd-server -n infra-tools 8080:443
```

Open:

```text
https://localhost:8080
```

Get the initial administrator password:

```bash
kubectl -n infra-tools get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d && echo
```

Use the following username:

```text
admin
```

## GitOps Application Repository

The ArgoCD Application manifest and nginx deployment instructions are stored in the separate repository:

[goit-argo](https://github.com/max-ilnytskyi/goit-argo)

## Destroy Infrastructure

After verification, remove AWS resources to avoid unnecessary charges:

```bash
terraform destroy
```

This does not destroy the backend resources created from the `bootstrap/` directory.

To remove the backend resources when they are no longer needed:

```bash
cd bootstrap
terraform destroy
cd ..
```
