resource "aws_kms_key" "eks_secrets" {
  description             = "${var.cluster_name} EKS secrets encryption"
  deletion_window_in_days = 30
  enable_key_rotation     = true
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.37.2"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  vpc_id     = var.vpc_id
  subnet_ids = var.private_subnet_ids

  cluster_endpoint_public_access       = true
  cluster_endpoint_private_access      = true
  cluster_endpoint_public_access_cidrs = [var.vpn_cidr]

  cluster_encryption_config = {
    provider_key_arn = aws_kms_key.eks_secrets.arn
    resources        = ["secrets"]
  }

  cluster_enabled_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  enable_irsa = true

  eks_managed_node_groups = {
    system = {
      instance_types = [var.system_instance_type]
      capacity_type  = "ON_DEMAND"
      min_size       = 3
      max_size       = 3
      desired_size   = 3
      labels         = { role = "system" }
      taints = [{
        key    = "CriticalAddonsOnly"
        value  = "true"
        effect = "NO_SCHEDULE"
      }]
    }

    app = {
      instance_types = var.app_instance_types
      capacity_type  = "ON_DEMAND"
      min_size       = var.app_node_min
      max_size       = var.app_node_max
      desired_size   = var.app_node_desired
      labels         = { role = "app" }
    }

    spot = {
      instance_types = var.spot_instance_types
      capacity_type  = "SPOT"
      min_size       = 0
      max_size       = 10
      desired_size   = 0
      labels         = { role = "spot" }
    }
  }

  tags = {
    Environment              = var.environment
    Terraform                = "true"
    "karpenter.sh/discovery" = var.cluster_name
  }
}
