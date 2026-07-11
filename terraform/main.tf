module "vpc" {
  source = "./modules/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  single_nat_gateway   = var.single_nat_gateway
}

module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  vpc_cidr     = module.vpc.vpc_cidr
}

module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
  environment  = var.environment
}

module "eks" {
  source = "./modules/eks"

  project_name            = var.project_name
  environment             = var.environment
  cluster_version         = var.eks_cluster_version
  vpc_id                  = module.vpc.vpc_id
  private_subnet_ids      = module.vpc.private_subnet_ids
  public_subnet_ids       = module.vpc.public_subnet_ids
  nodes_security_group_id = module.security.eks_nodes_security_group_id
  node_instance_types     = var.eks_node_instance_types
  node_desired_size       = var.eks_node_desired_size
  node_min_size           = var.eks_node_min_size
  node_max_size           = var.eks_node_max_size
}

module "secrets" {
  source = "./modules/secrets"

  project_name       = var.project_name
  environment        = var.environment
  db_master_username = var.db_master_username
}

module "rds" {
  source = "./modules/rds"

  project_name          = var.project_name
  environment           = var.environment
  private_subnet_ids    = module.vpc.private_subnet_ids
  security_group_id     = module.security.rds_security_group_id
  db_name               = var.db_name
  db_master_username    = var.db_master_username
  db_master_password    = module.secrets.db_password
  engine_version        = var.db_engine_version
  instance_class        = var.db_instance_class
  backup_retention_days = var.db_backup_retention_days
}

module "s3" {
  source = "./modules/s3"

  project_name = var.project_name
  environment  = var.environment
}

module "monitoring" {
  source = "./modules/monitoring"

  project_name            = var.project_name
  environment             = var.environment
  alert_email             = var.alert_email
  rds_cluster_id          = module.rds.cluster_id
  eks_node_group_asg_name = module.eks.node_group_asg_name
}

module "backup" {
  source = "./modules/backup"

  project_name = var.project_name
  environment  = var.environment

  resource_arns = [
    module.rds.cluster_arn,
    module.s3.bucket_arn,
  ]
}

module "climate_lambda" {
  source = "./modules/climate-lambda"
  count  = var.enable_climate_resilience ? 1 : 0

  project_name        = var.project_name
  environment         = var.environment
  sns_topic_arn       = module.monitoring.sns_topic_arn
  schedule_expression = var.climate_check_schedule
}
