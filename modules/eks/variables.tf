variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
}

variable "environment" {
  description = "dev / staging / prod"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for worker nodes"
  type        = list(string)
}

variable "vpn_cidr" {
  description = "VPN CIDR for API server access"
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
