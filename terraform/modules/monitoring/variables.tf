variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "alert_email" {
  type    = string
  default = ""
}

variable "rds_cluster_id" {
  type = string
}

variable "eks_node_group_asg_name" {
  type = string
}
