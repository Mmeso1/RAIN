# Architecture Decisions

This document explains the rationale behind the major architectural decisions made when designing **RAIN (Resilient Adaptive Infrastructure Network)**.

---

# Design Principles

The architecture was designed around five core principles.

- Automation
- Resilience
- Scalability
- Observability
- Security

Every service was selected to satisfy one or more of these principles while meeting the requirements of the DevOps Engineer challenge.

---

# Architectural Decisions

| Service                       | Why it was Selected                                                                                                                             |
| ----------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| **Terraform**                 | Enables Infrastructure as Code (IaC), allowing infrastructure to be version-controlled, repeatable and reproducible.                            |
| **GitHub Actions**            | Automates testing, container builds and deployments while reducing manual deployment effort.                                                    |
| **Docker**                    | Packages workloads into portable containers that can run consistently across development and production environments.                           |
| **Amazon ECR**                | Securely stores versioned Docker images used during automated deployments.                                                                      |
| **Amazon EKS**                | Provides managed Kubernetes for container orchestration, rolling deployments, self-healing and horizontal scaling.                              |
| **Application Load Balancer** | Distributes incoming traffic across healthy application instances while improving availability.                                                 |
| **Amazon Aurora PostgreSQL**  | Provides a highly available managed relational database with Multi-AZ deployment and automatic failover.                                        |
| **Amazon S3**                 | Stores backups and long-term data using highly durable object storage.                                                                          |
| **CloudWatch**                | Collects infrastructure metrics and triggers alarms when operational thresholds are exceeded.                                                   |
| **Prometheus**                | Continuously collects Kubernetes and application metrics for observability.                                                                     |
| **Grafana**                   | Visualises operational metrics through dashboards.                                                                                              |
| **Amazon SNS**                | Sends operational alerts to platform engineers when failures occur.                                                                             |
| **AWS Backup**                | Automates backup scheduling and supports disaster recovery planning.                                                                            |
| **AWS Lambda**                | Implements the optional Climate Resilience Extension by evaluating weather forecasts and preparing infrastructure before severe weather events. |

---

# High Availability

The platform achieves high availability through:

- Multi-AZ database deployment
- Kubernetes self-healing
- Load-balanced application traffic
- Automatic container replacement
- Cross-region disaster recovery

---

# Scalability

RAIN uses horizontal scaling to respond automatically to increased workload demand.

Scaling is achieved through:

- Kubernetes Horizontal Pod Autoscaler
- Cluster Autoscaler
- Load balancing

This approach allows compute resources to grow or shrink according to platform demand.

---

# Security

Security is integrated throughout the platform using:

- IAM least privilege
- Private networking
- Security Groups
- AWS Secrets Manager
- Encryption in transit
- Encryption at rest

---

# Cost Optimisation

To balance reliability with operational cost, the platform uses:

- Managed AWS services
- Horizontal autoscaling
- Warm standby disaster recovery
- Automatic scaling based on demand

This ensures resources are provisioned only when required while maintaining platform resilience.
