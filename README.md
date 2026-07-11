# 🌧️ RAIN

> **Resilient Adaptive Infrastructure Network**
>
> _A cloud-native infrastructure platform that automates the provisioning, deployment, monitoring, scaling, and recovery of the ADHCRI platform._

---

# Table of Contents

- [Overview](#overview)
- [Challenge Statement](#challenge-statement)
- [Solution Overview](#solution-overview)
- [Architecture](#architecture)
- [Key Capabilities](#key-capabilities)
- [Technology Stack](#technology-stack)
- [Repository Structure](#repository-structure)
- [Getting Started](#getting-started)
- [Documentation](#documentation)
- [Future Enhancements](#future-enhancements)
- [License](#license)

---

# Overview

RAIN (**Resilient Adaptive Infrastructure Network**) is a cloud-native infrastructure platform developed to address the **DevOps Engineer (Track H)** challenge in the **10Alytics Global Hackathon 2026**.

Rather than building another healthcare application, RAIN provides the resilient cloud infrastructure responsible for deploying, operating, monitoring, and recovering the **ASEAN Digital Health & Climate Resilience Initiative (ADHCRI)** platform.

Using Infrastructure as Code (IaC), Kubernetes orchestration, automated CI/CD pipelines, cloud-native observability, and disaster recovery mechanisms, RAIN enables the ADHCRI platform to remain highly available, scalable, and resilient despite infrastructure failures, climate-related disruptions, and increasing healthcare demand.

---

# Challenge Statement

The ADHCRI platform is expected to support healthcare workloads across ASEAN while processing a target footprint of **660 million records**.

However, healthcare insights cannot be generated, and machine learning models cannot be deployed if the infrastructure hosting them experiences:

- Infrastructure failures
- Seasonal typhoon disruptions
- Heavy traffic during disease outbreaks
- Limited computing capacity
- Power instability in rural communities
- Regional infrastructure outages

The challenge is therefore to design and script a **secure, automated cloud infrastructure pipeline** capable of:

- Provisioning cloud infrastructure
- Deploying workloads automatically
- Monitoring platform health
- Scaling infrastructure during increased demand
- Recovering automatically from failures
- Supporting disaster recovery and business continuity

---

# Solution Overview

RAIN provides a fully automated cloud-native platform that manages the complete operational lifecycle of the ADHCRI platform.

The platform automates:

- Infrastructure provisioning
- Application deployment
- Container orchestration
- Platform monitoring
- Failure detection
- Self-healing
- Horizontal scaling
- Disaster recovery

The solution is designed around cloud-native engineering principles including automation, resilience, scalability, observability, and security.

As an additional resilience capability, RAIN introduces a **Climate Resilience Extension**, allowing infrastructure to proactively prepare for severe weather events common across the ASEAN region.

---

# Architecture

RAIN consists of six core infrastructure layers.

1. CI/CD Pipeline
2. Networking & Traffic Management
3. Container Orchestration Platform
4. Data Layer
5. Observability & Platform Operations
6. Disaster Recovery & Climate Resilience

The complete architecture diagram and request flow can be found here:

📄 **docs/03-architecture.md**

---

# Key Capabilities

## Infrastructure as Code

Provision AWS infrastructure consistently using Terraform.

---

## Automated CI/CD

Automatically:

- Validate infrastructure
- Build container images
- Push images to Amazon ECR
- Deploy workloads to Amazon EKS

---

## Kubernetes Self-Healing

Automatically:

- Replace failed containers
- Restart unhealthy workloads
- Perform rolling deployments
- Maintain desired application state

---

## Dynamic Scaling

Automatically adjusts application capacity during periods of increased demand using Kubernetes Horizontal Pod Autoscaling and Cluster Autoscaler.

---

## High Availability

Designed using:

- Multi-AZ deployments
- Load balancing
- Database replication
- Automatic failover

---

## Observability

Provides complete operational visibility through:

- Prometheus
- Grafana
- Amazon CloudWatch
- Amazon SNS

---

## Disaster Recovery

Supports business continuity through:

- Automated backups
- Cross-region replication
- Recovery runbooks
- Warm standby infrastructure

---

## Climate Resilience Extension

A scheduled AWS Lambda function monitors weather forecasts and infrastructure risk indicators.

When elevated climate risk is detected, RAIN prepares the platform by:

- Increasing infrastructure resilience
- Verifying backup readiness
- Preparing disaster recovery resources
- Alerting platform operators

---

# Technology Stack

| Category                | Technology                                     |
| ----------------------- | ---------------------------------------------- |
| Cloud Platform          | AWS                                            |
| Infrastructure as Code  | Terraform                                      |
| Containerisation        | Docker                                         |
| Container Orchestration | Amazon EKS                                     |
| CI/CD                   | GitHub Actions                                 |
| Container Registry      | Amazon ECR                                     |
| Database                | Amazon Aurora PostgreSQL                       |
| Monitoring              | Prometheus                                     |
| Dashboards              | Grafana                                        |
| Cloud Monitoring        | Amazon CloudWatch                              |
| Notifications           | Amazon SNS                                     |
| Backup                  | AWS Backup                                     |
| Object Storage          | Amazon S3                                      |
| Security                | IAM, Security Groups, AWS WAF, Secrets Manager |

---

# Repository Structure

```text
RAIN
│
├── app/
├── terraform/
├── kubernetes/
├── diagrams/
├── docs/
│   ├── 01-problem-statement.md
│   ├── 02-solution-overview.md
│   ├── 03-architecture.md
│   ├── 04-architecture-decisions.md
│   ├── 05-observability-runbook.md
│   ├── 06-disaster-recovery.md
│   ├── 07-security.md
│   └── 08-scalability-cost.md
│
├── .github/
│
└── README.md
```

---

# Getting Started

## Clone Repository

```bash
git clone https://github.com/<username>/RAIN.git

cd RAIN
```

## Provision Infrastructure

```bash
terraform init

terraform validate

terraform plan

terraform apply
```

## Deploy Kubernetes Resources

```bash
kubectl apply -f kubernetes/
```

> **Note**
>
> This repository demonstrates the infrastructure architecture and deployment automation developed for the 10Alytics Global Hackathon 2026. Provisioning AWS resources requires appropriate AWS credentials and may incur cloud usage costs.

---

# Documentation

| Document                                                         | Description                                            |
| ---------------------------------------------------------------- | ------------------------------------------------------ |
| [01 - Problem Statement](docs/01-problem-statement.md)           | Defines the infrastructure challenge addressed by RAIN |
| [02 - Solution Overview](docs/02-solution-overview.md)           | High-level overview of the proposed solution           |
| [03 - Architecture](docs/03-architecture.md)                     | Infrastructure architecture and deployment workflow    |
| [04 - Architecture Decisions](docs/04-architecture-decisions.md) | Technical justification for architectural choices      |
| [05 - Observability Runbook](docs/05-observability-runbook.md)   | Monitoring strategy, alerts, and operational runbooks  |
| [06 - Disaster Recovery](docs/06-disaster-recovery.md)           | Backup, failover, and business continuity strategy     |
| [07 - Security](docs/07-security.md)                             | Security architecture and protection mechanisms        |
| [08 - Scalability & Cost](docs/08-scalability-cost.md)           | Scaling strategy and cost optimisation decisions       |

---

# Future Enhancements

Future iterations of RAIN may include:

- GitOps using ArgoCD
- Chaos Engineering
- Service Mesh (Istio)
- AI-assisted anomaly detection
- Predictive infrastructure optimisation
- Policy-as-Code using Open Policy Agent
- FinOps dashboards
- Multi-region Active-Active deployments

---

# License

Developed as part of the **10Alytics Global Hackathon 2026**.

This repository is intended for demonstration, educational, and portfolio purposes.
