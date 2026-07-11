variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-southeast-1"
}

variable "project_name" {
  default = "rain"
}

variable "environment" {
  default = "dev"
}