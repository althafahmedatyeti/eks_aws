data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

module "vpc" {
  source = "../../modules/vpc"

  cluster_name         = var.cluster_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  intra_subnet_cidrs   = var.intra_subnet_cidrs
}

module "eks" {
  source = "../../modules/eks"

  cluster_name        = var.cluster_name
  cluster_version     = var.cluster_version
  environment         = var.environment
  vpc_id              = module.vpc.vpc_id
  private_subnet_ids  = module.vpc.private_subnets
  vpn_cidr            = var.vpn_cidr
  system_instance_type = var.system_instance_type
  app_instance_types  = var.app_instance_types
  spot_instance_types = var.spot_instance_types
  app_node_min        = var.app_node_min
  app_node_max        = var.app_node_max
  app_node_desired    = var.app_node_desired
  node_volume_size    = var.node_volume_size

  depends_on = [module.vpc]
}
