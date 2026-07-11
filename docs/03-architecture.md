# Architecture

## Overview

RAIN (Resilient Adaptive Infrastructure Network) is a cloud-native infrastructure platform designed to automate the deployment, monitoring, scaling and recovery of the ADHCRI platform.

The architecture follows a layered approach that separates infrastructure provisioning, application delivery, workload orchestration, data storage, observability and disaster recovery.

The platform is designed to remain resilient during infrastructure failures, heavy computational workloads and climate-related disruptions while supporting large-scale healthcare workloads.

---

# Architecture Overview

```text
                        Developer
                            │
                            ▼
                     GitHub Repository
                            │
                            ▼
                  GitHub Actions (CI/CD)
                            │
      Build → Test → Scan → Docker Image
                            │
                            ▼
                       Amazon ECR
                            │
                            ▼
────────────────────────────────────────────────────

            AWS Application Load Balancer

                            │

────────────────────────────────────────────────────

                  Amazon EKS Cluster

        ┌──────────────────────────────┐
        │ ADHCRI API                   │
        │ Data Pipeline Service        │
        │ ML Service                   │
        │ Prometheus Exporter          │
        └──────────────────────────────┘

                            │

────────────────────────────────────────────────────

          Amazon Aurora PostgreSQL

                            │

                     Amazon S3

────────────────────────────────────────────────────

     Prometheus • Grafana • CloudWatch

                            │

                        Amazon SNS

────────────────────────────────────────────────────

        AWS Backup

        Warm Standby Region

────────────────────────────────────────────────────

Climate Resilience Extension

EventBridge

↓

AWS Lambda

↓

Weather Intelligence

↓

Increase Resilience Posture
```

---

# Infrastructure Layers

## Continuous Integration & Delivery

Infrastructure and application changes begin in GitHub.

GitHub Actions automatically:

- validates code
- builds Docker images
- pushes images to Amazon ECR
- deploys workloads to Kubernetes

---

## Networking

An Application Load Balancer distributes incoming requests across healthy Kubernetes workloads.

This removes single points of failure and improves application availability.

---

## Compute Layer

Amazon EKS hosts containerised workloads including:

- ADHCRI API
- Data Pipeline
- Machine Learning Service

Kubernetes provides:

- self-healing
- rolling deployments
- horizontal scaling
- workload orchestration

---

## Data Layer

Amazon Aurora PostgreSQL stores operational platform data.

Amazon S3 stores:

- backups
- exported datasets
- long-term object storage

---

## Observability Layer

Prometheus collects application and Kubernetes metrics.

CloudWatch monitors AWS infrastructure.

Grafana provides operational dashboards.

Amazon SNS notifies operators when alerts are triggered.

---

## Disaster Recovery Layer

AWS Backup protects persistent data.

A secondary AWS Region provides warm standby capability for disaster recovery.

---

# Platform Workflow

1. Infrastructure or application changes are committed to GitHub.

2. GitHub Actions automatically validates and builds the project.

3. Docker images are pushed to Amazon ECR.

4. Amazon EKS performs rolling deployments.

5. The Application Load Balancer routes traffic only to healthy workloads.

6. Prometheus and CloudWatch continuously monitor infrastructure health.

7. Kubernetes automatically replaces failed containers.

8. Horizontal Pod Autoscaler increases application capacity during increased demand.

9. AWS Backup continuously protects platform data.

10. If severe weather is predicted, the Climate Resilience Extension prepares the platform for increased operational risk.

---

# Failure Scenarios

## Pod Failure

Kubernetes automatically replaces unhealthy containers while the load balancer routes traffic to healthy workloads.

---

## Node Failure

Workloads are rescheduled to healthy worker nodes.

Cluster Autoscaler provisions additional compute capacity if required.

---

## Database Failure

Aurora automatically performs Multi-AZ failover.

Applications reconnect without manual intervention.

---

## Traffic Spike

Horizontal Pod Autoscaler creates additional application replicas.

Cluster Autoscaler adds worker nodes when cluster capacity becomes constrained.

---

## Regional Failure

The disaster recovery environment enables workloads to be restored within the recovery objectives defined for the platform.

---

# Summary

The architecture combines Infrastructure as Code, automated deployment, container orchestration, observability and disaster recovery into a single operational platform capable of supporting resilient healthcare workloads across ASEAN.
