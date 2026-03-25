# General
environment     = "dev"
cluster_name    = "dev-eks"
aws_region      = "us-east-1"
cluster_version = "1.29"
account_id      = "184759770660"

# Network
vpc_cidr             = "10.0.0.0/16"
azs                  = ["us-east-1a", "us-east-1b", "us-east-1c"]
public_subnet_cidrs  = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
private_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
intra_subnet_cidrs   = ["10.0.52.0/24", "10.0.53.0/24", "10.0.54.0/24"]
vpn_cidr             = "106.76.166.211/32"

# Node Groups
system_instance_type = "t3.medium"
app_instance_types   = ["t3.medium"]
spot_instance_types  = ["t3.medium"]

app_node_min     = 1
app_node_max     = 2
app_node_desired = 1
node_volume_size = 20
