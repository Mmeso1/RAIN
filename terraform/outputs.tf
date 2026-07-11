output "vpc_id" {
  description = "ID of the RAIN VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "ecr_repository_url" {
  description = "Amazon ECR repository used by the CI/CD pipeline"
  value       = module.ecr.repository_url
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "eks_cluster_autoscaler_role_arn" {
  description = "IAM role ARN to annotate the cluster-autoscaler service account with (IRSA)"
  value       = module.eks.cluster_autoscaler_role_arn
}

output "eks_lb_controller_role_arn" {
  description = "IAM role ARN to annotate the aws-load-balancer-controller service account with (IRSA)"
  value       = module.eks.lb_controller_role_arn
}

output "waf_web_acl_arn" {
  description = "Web ACL ARN to reference from kubernetes/ingress.yaml"
  value       = module.security.waf_web_acl_arn
}

output "aurora_writer_endpoint" {
  value = module.rds.writer_endpoint
}

output "aurora_reader_endpoint" {
  value = module.rds.reader_endpoint
}

output "db_credentials_secret_arn" {
  description = "Secrets Manager ARN holding the Aurora master credentials"
  value       = module.secrets.secret_arn
}

output "backups_bucket_name" {
  value = module.s3.bucket_name
}

output "sns_alerts_topic_arn" {
  value = module.monitoring.sns_topic_arn
}

output "backup_vault_name" {
  value = module.backup.vault_name
}
