terraform {
  backend "s3" {
    bucket       = "mlops-lesson-5-6-tfstate-001"
    key          = "eks-vpc-cluster/terraform.tfstate"
    region       = "us-east-1"
    profile      = "terraform"
    encrypt      = true
    use_lockfile = true
  }
}