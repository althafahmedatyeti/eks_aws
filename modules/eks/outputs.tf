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
  value       = module.eks.cluster_certificate_authority_data
}

output "oidc_provider_arn" {
  description = "OIDC provider ARN"
  value       = module.eks.oidc_provider_arn
}

output "oidc_provider_url" {
  description = "OIDC provider URL"
  value       = module.eks.oidc_provider
}

output "node_role_arn" {
  description = "IAM role ARN for app node group"
  value       = module.eks.eks_managed_node_groups["app"].iam_role_arn
}

output "nodes_sg_id" {
  description = "Node security group ID"
  value       = module.eks.node_security_group_id
}

output "control_plane_sg_id" {
  description = "Control plane security group ID"
  value       = module.eks.cluster_security_group_id
}

output "kms_secrets_arn" {
  description = "KMS key ARN for secrets encryption"
  value       = aws_kms_key.eks_secrets.arn
}
