# Security

## Overview

RAIN adopts a security-first approach to protect the infrastructure hosting the ADHCRI platform.

Security is embedded throughout the platform rather than added as an afterthought. The architecture follows the principle of **defence in depth**, combining identity management, network isolation, encryption, and least-privilege access controls to reduce operational risk.

---

# Security Objectives

The security architecture aims to:

- Protect infrastructure from unauthorised access.
- Secure communication between services.
- Protect sensitive platform data.
- Minimise the blast radius of security incidents.
- Support secure infrastructure automation.

---

# Security Architecture

| Component           | Purpose                                                                  |
| ------------------- | ------------------------------------------------------------------------ |
| IAM                 | Controls access to AWS resources using least privilege.                  |
| Security Groups     | Restrict inbound and outbound traffic between infrastructure components. |
| Private Subnets     | Prevent direct public access to application workloads and databases.     |
| AWS WAF             | Protects the platform against common web attacks.                        |
| AWS Secrets Manager | Securely stores application secrets and credentials.                     |
| AWS KMS             | Encrypts sensitive data stored within AWS services.                      |
| TLS                 | Encrypts communication between clients and platform services.            |

---

# Identity & Access Management

AWS Identity and Access Management (IAM) is used to control access to cloud resources.

The platform follows the **Principle of Least Privilege**, ensuring users and services receive only the permissions required to perform their responsibilities.

---

# Network Security

The platform is deployed within an Amazon VPC.

Public-facing resources are limited to the Application Load Balancer.

The following components remain within private subnets:

- Amazon EKS worker nodes
- Amazon Aurora PostgreSQL
- Internal platform services

This reduces exposure to the public internet.

---

# Secrets Management

Application credentials, database passwords and API keys are stored in AWS Secrets Manager.

Sensitive information is never hardcoded within source code or Terraform configuration files.

---

# Data Protection

Data is protected using encryption both:

- At Rest
- In Transit

Encryption is provided through AWS managed services and TLS communication.

---

# Security Monitoring

CloudWatch continuously monitors infrastructure events.

Security-related events generate notifications through Amazon SNS, enabling rapid investigation and response.

---

# Security Best Practices

RAIN follows cloud security best practices including:

- Least Privilege Access
- Encryption by Default
- Infrastructure as Code
- Secure Secret Management
- Network Segmentation
- Automated Monitoring
- Managed Cloud Services

---

# Summary

Security is integrated throughout the RAIN platform to protect infrastructure, workloads and data while supporting reliable cloud operations for the ADHCRI platform.
