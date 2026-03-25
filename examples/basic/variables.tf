variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "environment" {
  description = "dev / staging / prod"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "account_id" {
  description = "AWS account ID"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  type        = list(string)
}

variable "intra_subnet_cidrs" {
  description = "Isolated subnet CIDRs"
  type        = list(string)
}

variable "vpn_cidr" {
  description = "VPN CIDR for API server access"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
}

variable "system_instance_type" {
  description = "Instance type for system node group"
  type        = string
  default     = "t3.medium"
}

variable "app_instance_types" {
  description = "Instance types for app node group"
  type        = list(string)
}

variable "spot_instance_types" {
  description = "Instance types for spot node group"
  type        = list(string)
}

variable "app_node_min" {
  description = "App node group minimum size"
  type        = number
}

variable "app_node_max" {
  description = "App node group maximum size"
  type        = number
}

variable "app_node_desired" {
  description = "App node group desired size"
  type        = number
}

variable "node_volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}
