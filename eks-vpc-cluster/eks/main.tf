data "terraform_remote_state" "vpc" {
  count = var.use_remote_state ? 1 : 0

  backend = "s3"

  config = {
    bucket = var.vpc_remote_state_bucket
    key    = var.vpc_remote_state_key
    region = var.vpc_remote_state_region
  }
}

locals {
  vpc_id = var.use_remote_state ? data.terraform_remote_state.vpc[0].outputs.vpc_id : var.vpc_id

  private_subnets = var.use_remote_state ? data.terraform_remote_state.vpc[0].outputs.private_subnets : var.private_subnets

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Terraform   = "true"
  }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  cluster_endpoint_public_access = true

  enable_cluster_creator_admin_permissions = true

  vpc_id     = local.vpc_id
  subnet_ids = local.private_subnets

  cluster_addons = {
    coredns = {
      most_recent = true
    }

    kube-proxy = {
      most_recent = true
    }

    vpc-cni = {
      most_recent = true
    }
  }

  eks_managed_node_groups = {
    cpu = {
      name = "${var.cluster_name}-cpu"

      iam_role_name            = "eks-cpu-ng-role"
      iam_role_use_name_prefix = false

      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = var.node_instance_types

      min_size     = 1
      max_size     = 2
      desired_size = 1

      labels = {
        node_group = "cpu"
        workload   = "general"
      }

      tags = merge(local.common_tags, {
        NodeGroup = "cpu"
      })
    }

    gpu = {
      name = "${var.cluster_name}-gpu"

      iam_role_name            = "eks-gpu-ng-role"
      iam_role_use_name_prefix = false

      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = var.node_instance_types

      min_size     = 1
      max_size     = 2
      desired_size = 1

      labels = {
        node_group = "gpu"
        workload   = "gpu"
      }

      tags = merge(local.common_tags, {
        NodeGroup = "gpu"
      })
    }
  }

  tags = local.common_tags
}