# Observability & Operational Runbook

## Overview

RAIN continuously monitors infrastructure and application health to detect failures before they impact platform users.

The observability stack combines CloudWatch, Prometheus, Grafana and Amazon SNS to provide operational visibility, alerting and automated recovery.

---

# Monitoring Components

| Service           | Responsibility                     |
| ----------------- | ---------------------------------- |
| Amazon CloudWatch | Infrastructure monitoring          |
| Prometheus        | Kubernetes and application metrics |
| Grafana           | Operational dashboards             |
| Amazon SNS        | Alert notifications                |

---

# Key Metrics

The following metrics are continuously monitored.

| Metric                | Purpose                        |
| --------------------- | ------------------------------ |
| CPU Utilisation       | Detect resource exhaustion     |
| Memory Utilisation    | Detect memory pressure         |
| Pod Health            | Detect failed containers       |
| Node Health           | Detect unhealthy worker nodes  |
| HTTP Error Rate       | Identify application failures  |
| Response Time         | Detect performance degradation |
| Database Availability | Ensure continuous access       |
| Disk Utilisation      | Prevent storage exhaustion     |

---

# Alert Conditions

| Event            | Response                                           |
| ---------------- | -------------------------------------------------- |
| CPU > 80%        | Trigger autoscaling                                |
| Pod Failure      | Kubernetes recreates pod                           |
| Node Failure     | Cluster Autoscaler provisions replacement capacity |
| High Error Rate  | Send SNS notification                              |
| Database Failure | Aurora Multi-AZ failover                           |
| Region Failure   | Initiate disaster recovery procedures              |

---

# Automated Recovery

The platform automatically responds to common infrastructure failures.

## Pod Failure

1. Kubernetes detects unhealthy pod.
2. Failed pod is terminated.
3. Replacement pod is created.
4. Traffic is routed to healthy pods.

---

## Node Failure

1. Kubernetes reschedules affected workloads.
2. Cluster Autoscaler provisions additional compute capacity if required.
3. Platform returns to desired state.

---

## Database Failure

1. Aurora detects failure.
2. Automatic failover is initiated.
3. Application reconnects to the new primary instance.

---

## High CPU Utilisation

1. Prometheus detects sustained CPU usage.
2. Horizontal Pod Autoscaler increases application replicas.
3. Cluster Autoscaler adds worker nodes if necessary.

---

# Notification Workflow

```text
CloudWatch / Prometheus

↓

Alert Triggered

↓

Amazon SNS

↓

Platform Engineer

↓

Operational Investigation
```

---

# Operational Dashboards

Grafana dashboards provide visibility into:

- Infrastructure health
- Kubernetes cluster status
- Application availability
- Resource utilisation
- Database performance
- Deployment history

---

# Climate Resilience Extension

As an optional enhancement, AWS Lambda periodically evaluates severe weather forecasts.

When elevated climate risk is detected, the platform can:

- notify operators
- verify backup readiness
- prepare disaster recovery resources
- increase operational awareness

This capability complements the platform's core self-healing behaviour without replacing existing monitoring and recovery mechanisms.
