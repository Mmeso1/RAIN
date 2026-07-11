# Disaster Recovery & Business Continuity

## Overview

RAIN is designed to minimise service disruption caused by infrastructure failures, availability zone outages and regional disasters.

The disaster recovery strategy combines automated backups, infrastructure redundancy and managed failover to maintain platform availability.

---

# Disaster Recovery Objectives

| Objective                      | Strategy                      |
| ------------------------------ | ----------------------------- |
| Minimise downtime              | Multi-AZ deployment           |
| Protect persistent data        | Automated backups             |
| Recover infrastructure quickly | Infrastructure as Code        |
| Maintain service availability  | Kubernetes self-healing       |
| Reduce operational risk        | Automated recovery procedures |

---

# Backup Strategy

The platform protects critical resources using AWS Backup.

Protected resources include:

- Amazon Aurora PostgreSQL
- Amazon S3
- Persistent storage volumes

Backups are scheduled automatically and retained according to the platform's recovery policy.

---

# Recovery Strategy

## Application Failure

**Trigger**

Application container becomes unhealthy.

**Recovery**

- Kubernetes terminates failed pod.
- Replacement pod is created automatically.
- Application Load Balancer routes traffic only to healthy workloads.

---

## Worker Node Failure

**Trigger**

Kubernetes worker node becomes unavailable.

**Recovery**

- Running workloads are rescheduled.
- Cluster Autoscaler provisions replacement compute capacity when required.

---

## Database Failure

**Trigger**

Primary Aurora instance becomes unavailable.

**Recovery**

Aurora automatically performs Multi-AZ failover and promotes the standby instance.

Application connectivity is restored automatically.

---

## Availability Zone Failure

**Trigger**

An AWS Availability Zone becomes unavailable.

**Recovery**

Remaining Availability Zones continue serving application traffic while failed infrastructure is replaced.

---

## Regional Disaster

**Trigger**

Primary AWS Region becomes unavailable.

**Recovery**

The disaster recovery environment is activated.

Infrastructure can be recreated using Terraform while persistent data is restored from backups and replicated databases.

---

# Business Continuity

The platform maintains operational continuity through:

- Infrastructure as Code
- Automated deployment pipelines
- Continuous monitoring
- Kubernetes self-healing
- Managed database failover
- Automated backups
- Warm standby disaster recovery

---

# Recovery Workflow

```text
Infrastructure Failure

↓

CloudWatch / Prometheus

↓

Alert Generated

↓

Automatic Recovery

↓

Platform Restored

↓

Engineer Notification
```

---

# Recovery Testing

Disaster recovery should be validated through regular testing including:

- Backup restoration
- Kubernetes recovery
- Database failover
- Infrastructure recreation using Terraform

Testing verifies that recovery procedures remain reliable and repeatable.

---

# Climate Resilience

As an additional resilience capability, AWS Lambda periodically evaluates external weather conditions.

When elevated climate risk is detected, operators are notified and the platform prepares for increased operational demand by verifying disaster recovery readiness and infrastructure health.

This capability supplements the platform's existing disaster recovery mechanisms and supports the climate resilience objectives of the ADHCRI initiative.

---

# Summary

The disaster recovery strategy ensures that the ADHCRI platform can recover quickly from infrastructure failures while maintaining availability, protecting data and reducing operational risk through automation.
