# Scalability & Cost Optimisation

## Overview

RAIN is designed to scale automatically as platform demand increases while balancing infrastructure reliability with operational cost.

The architecture prioritises horizontal scaling, managed cloud services and infrastructure automation to ensure resources are provisioned only when required.

---

# Scalability Strategy

The platform adopts a **horizontal scaling** approach.

Rather than increasing the size of existing servers, additional application instances are created automatically when demand increases.

This approach improves availability while reducing single points of failure.

---

# Compute Scaling

Amazon EKS provides container orchestration for platform workloads.

Scaling is achieved through:

- Horizontal Pod Autoscaler (HPA)
- Kubernetes Cluster Autoscaler

The Horizontal Pod Autoscaler increases or decreases application replicas based on workload metrics such as CPU utilisation.

When additional cluster capacity is required, the Cluster Autoscaler provisions additional worker nodes automatically.

---

# Database Scaling

Amazon Aurora PostgreSQL supports:

- Multi-AZ deployment
- Read Replicas
- Automatic failover

This enables the platform to handle increased read workloads while maintaining high availability.

---

# Storage Scaling

Amazon S3 provides virtually unlimited object storage for:

- platform backups
- exported datasets
- archived platform assets

Its durability and scalability make it suitable for long-term storage.

---

# Traffic Management

The Application Load Balancer distributes incoming requests across healthy application instances.

Traffic is balanced automatically to improve application responsiveness during periods of increased demand.

---

# Cost Optimisation Strategy

To balance resilience with operational efficiency, the platform adopts several cost optimisation strategies.

| Strategy                       | Benefit                                                              |
| ------------------------------ | -------------------------------------------------------------------- |
| Horizontal Autoscaling         | Resources are provisioned only when demand increases.                |
| Managed AWS Services           | Reduces infrastructure maintenance overhead.                         |
| Warm Standby Disaster Recovery | Improves resilience without the cost of an active-active deployment. |
| Amazon S3                      | Low-cost, durable storage for backups and archived data.             |
| Infrastructure as Code         | Reduces manual operational effort and configuration drift.           |

---

# Why Horizontal Scaling?

The ADHCRI platform may experience sudden increases in workload during disease outbreaks or other public health events.

Horizontal scaling enables the platform to respond automatically by increasing application capacity while maintaining service availability.

---

# Expected Outcomes

RAIN provides:

- Elastic infrastructure
- Automated scaling
- High availability
- Cost-efficient resource utilisation
- Reliable cloud operations
- Reduced operational overhead

---

# Summary

The scalability strategy combines Kubernetes autoscaling, managed AWS services and Infrastructure as Code to provide a resilient platform capable of supporting large-scale healthcare workloads while maintaining operational efficiency.
