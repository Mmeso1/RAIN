variable "aws_region" {
  description = "Primary AWS region for the RAIN platform"
  type        = string
  default     = "ap-southeast-1"
}

variable "dr_region" {
  description = "Secondary AWS region used for warm-standby disaster recovery"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Short project identifier used to prefix and tag all resources"
  type        = string
  default     = "rain"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
  default     = "dev"
}

# ---------------------------------------------------------------------------
# Networking
# ---------------------------------------------------------------------------

variable "vpc_cidr" {
  description = "CIDR block for the RAIN VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones the VPC subnets are spread across"
  type        = list(string)
  default     = ["ap-southeast-1a", "ap-southeast-1b", "ap-southeast-1c"]
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets (one per AZ)"
  type        = list(string)
  default     = ["10.20.0.0/24", "10.20.1.0/24", "10.20.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets (one per AZ)"
  type        = list(string)
  default     = ["10.20.10.0/24", "10.20.11.0/24", "10.20.12.0/24"]
}

variable "single_nat_gateway" {
  description = "Use a single NAT Gateway for all private subnets to reduce cost. Set to false for a NAT Gateway per AZ (higher availability)."
  type        = bool
  default     = true
}

# ---------------------------------------------------------------------------
# EKS
# ---------------------------------------------------------------------------

variable "eks_cluster_version" {
  description = "Kubernetes version for the EKS control plane"
  type        = string
  default     = "1.30"
}

variable "eks_node_instance_types" {
  description = "EC2 instance types used by the managed EKS node group"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "eks_node_desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "eks_node_min_size" {
  description = "Minimum number of worker nodes (Cluster Autoscaler floor)"
  type        = number
  default     = 2
}

variable "eks_node_max_size" {
  description = "Maximum number of worker nodes (Cluster Autoscaler ceiling)"
  type        = number
  default     = 6
}

# ---------------------------------------------------------------------------
# Data layer
# ---------------------------------------------------------------------------

variable "db_name" {
  description = "Name of the initial Aurora PostgreSQL database"
  type        = string
  default     = "adhcri"
}

variable "db_master_username" {
  description = "Master username for the Aurora PostgreSQL cluster"
  type        = string
  default     = "rain_admin"
}

variable "db_engine_version" {
  description = "Aurora PostgreSQL engine version"
  type        = string
  default     = "16.4"
}

variable "db_instance_class" {
  description = "Instance class for Aurora cluster instances"
  type        = string
  default     = "db.r6g.large"
}

variable "db_backup_retention_days" {
  description = "Number of days to retain automated Aurora backups"
  type        = number
  default     = 7
}

# ---------------------------------------------------------------------------
# Observability & alerting
# ---------------------------------------------------------------------------

variable "alert_email" {
  description = "Email address subscribed to the platform SNS alert topic. Leave empty to skip the subscription."
  type        = string
  default     = ""
}

# ---------------------------------------------------------------------------
# Climate Resilience Extension
# ---------------------------------------------------------------------------

variable "enable_climate_resilience" {
  description = "Deploy the Climate Resilience Extension (scheduled Lambda + EventBridge)"
  type        = bool
  default     = true
}

variable "climate_check_schedule" {
  description = "EventBridge schedule expression controlling how often the climate risk Lambda runs"
  type        = string
  default     = "rate(6 hours)"
}
