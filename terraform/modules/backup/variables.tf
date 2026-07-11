variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "resource_arns" {
  description = "ARNs of resources to protect with AWS Backup (e.g. Aurora cluster, S3 bucket)"
  type        = list(string)
}
