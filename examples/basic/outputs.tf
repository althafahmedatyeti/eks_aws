output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnets
}

output "intra_subnet_ids" {
  description = "Isolated subnet IDs"
  value       = module.vpc.intra_subnets
}

output "nat_public_ips" {
  description = "NAT Gateway public IPs"
  value       = module.vpc.nat_public_ips
}

output "azs" {
  description = "AZs used"
  value       = module.vpc.azs
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS API server endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_ca" {
  description = "Base64 cluster CA"
  value       = module.eks.cluster_ca
}

output "oidc_provider_arn" {
  description = "OIDC provider ARN"
  value       = module.eks.oidc_provider_arn
}

output "oidc_provider_url" {
  description = "OIDC provider URL"
  value       = module.eks.oidc_provider_url
}

output "node_role_arn" {
  description = "IAM role ARN for app node group"
  value       = module.eks.node_role_arn
}

output "nodes_sg_id" {
  description = "Node security group ID"
  value       = module.eks.nodes_sg_id
}

output "control_plane_sg_id" {
  description = "Control plane security group ID"
  value       = module.eks.control_plane_sg_id
}

output "kms_secrets_arn" {
  description = "KMS key ARN for secrets encryption"
  value       = module.eks.kms_secrets_arn
}

output "kubeconfig_command" {
  description = "Run this to update your local kubeconfig"
  value       = "aws eks update-kubeconfig --region ${var.aws_region} --name ${var.cluster_name}"
}
