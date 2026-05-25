# EKS VPC Cluster

Terraform project for creating AWS VPC and EKS cluster with two managed node groups.

## Structure

```text
eks-vpc-cluster/
├── bootstrap/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tf
├── backend.tf
├── .gitignore
├── vpc/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tf
│   └── backend.tf
├── eks/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tf
│   └── backend.tf
└── README.md
```

## Requirements

- Terraform >= 1.5.0
- AWS CLI
- kubectl
- AWS profile: `terraform`
- AWS region: `us-east-1`

## AWS profile

```bash
aws configure --profile terraform
aws sts get-caller-identity --profile terraform
```

## Terraform backend

Backend resources are created from the `bootstrap/` directory.

The root Terraform state is stored in S3:

```text
s3://mlops-lesson-5-6-tfstate-001/eks-vpc-cluster/terraform.tfstate
```

S3 native lock file is enabled in `backend.tf`:

```hcl
use_lockfile = true
```

If the bucket name is already taken, change it in both files:

```text
bootstrap/variables.tf
backend.tf
```

## Create backend resources

```bash
cd bootstrap
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
cd ..
```

## Deploy infrastructure

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## Connect to EKS

```bash
aws eks --region us-east-1 --profile terraform update-kubeconfig --name eks-vpc-cluster-dev
kubectl get nodes
kubectl get nodes --show-labels
```

## Destroy infrastructure

```bash
terraform destroy
```

This destroys only the root infrastructure: VPC, EKS cluster, node groups, subnets, route tables and related resources.

It does not destroy the `bootstrap/` resources.

## Destroy backend resources

Run this only when the backend bucket is no longer needed.

```bash
cd bootstrap
terraform destroy
cd ..
```

If the S3 bucket contains state files or old object versions, empty the bucket first.
