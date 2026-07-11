# RAIN Terraform

Infrastructure as Code for the ADHCRI platform's AWS footprint.

## Layout

```text
terraform/
├── providers.tf          Terraform + AWS provider configuration
├── variables.tf           Root input variables
├── main.tf                 Wires the modules below together
├── outputs.tf              Root outputs (cluster endpoint, ECR URL, etc.)
├── terraform.tfvars.example
└── modules/
    ├── vpc/               VPC, public/private subnets, NAT gateways
    ├── security/          Security groups (ALB, EKS nodes, RDS) + WAFv2 Web ACL
    ├── ecr/               Container image repository
    ├── eks/               EKS cluster, managed node group, OIDC/IRSA roles
    │                      (cluster-autoscaler, aws-load-balancer-controller)
    ├── secrets/           Aurora master credentials in Secrets Manager
    ├── rds/               Aurora PostgreSQL cluster (Multi-AZ)
    ├── s3/                Encrypted, versioned backups/exports bucket
    ├── monitoring/        SNS alert topic + CloudWatch alarms
    ├── backup/            AWS Backup vault, plan and selection
    └── climate-lambda/    Climate Resilience Extension (Lambda + EventBridge)
```

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars   # then edit values

terraform init
terraform validate
terraform plan
terraform apply
```

## Notes

- State is local by default. For shared/production use, uncomment and
  configure the `backend "s3"` block in `providers.tf`.
- The Aurora master password is generated with `random_password` and stored
  only in AWS Secrets Manager (`module.secrets`) - it is never written to
  `terraform.tfvars` or committed to source control.
- The AWS Load Balancer Controller and Kubernetes Cluster Autoscaler must be
  installed into the cluster (e.g. via Helm) and their service accounts
  annotated with the `eks_lb_controller_role_arn` /
  `eks_cluster_autoscaler_role_arn` outputs to complete IRSA wiring.
- `kubernetes/ingress.yaml` should reference `waf_web_acl_arn` via the
  `alb.ingress.kubernetes.io/wafv2-acl-arn` annotation.
