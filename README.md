# kakebo-infra

Infrastructure as Code for **kakebo**, a personal learning project that parses paystub PDFs into itemized records and runs on AWS EKS.

This repository holds the Terraform that creates the AWS environment. Application code lives in a separate repository, and Kubernetes manifests for Argo CD will live in `kakebo-gitops`.

| Repository | Purpose |
| --- | --- |
| `kakebo-services` | Application code (Java 25, Spring Boot, Maven multi-module: api, worker, web, parser, common) |
| `kakebo-infra` (this repo) | AWS infrastructure with Terraform |
| `kakebo-gitops` (planned) | Kubernetes manifests synced by Argo CD |

## What it will create

- **Network**: VPC with public and private subnets across two availability zones
- **Kubernetes**: EKS cluster with x86_64 (amd64) worker nodes, because the runtime image is pinned to `eclipse-temurin:25-jre` linux/amd64
- **Images**: ECR repositories for `api`, `worker`, and `web`
- **Ingress**: AWS Load Balancer Controller with an Application Load Balancer
- **Data**: RDS for PostgreSQL
- **Async processing**: S3 bucket for uploaded PDFs and an SQS queue between `api` and `worker`
- **Access**: IAM roles for pods (IRSA or EKS Pod Identity) and GitHub Actions OIDC for CI

Details such as node type (managed node group vs Fargate), NAT strategy, and instance sizes are still being decided.

## Cost principle

This is a personal budget project. The environment is meant to be **created for a practice session and destroyed afterwards** (`terraform apply` → practice → `terraform destroy`). Long-lived, cheap resources (for example the Terraform state bucket and ECR) may stay up between sessions; anything billed per hour (EKS control plane, nodes, NAT, load balancers, RDS) should not.

## Planned layout

```
.
├── bootstrap/        # Remote state backend (S3 bucket, lock), applied once
├── modules/          # Reusable modules (network, eks, data, ...)
└── envs/
    └── dev/          # The single practice environment
```

## Prerequisites

- Terraform
- AWS CLI with credentials for the target account
- kubectl

## Usage

```bash
cd envs/dev
terraform init
terraform plan
terraform apply

# When the practice session is over
terraform destroy
```

## Status

Work in progress. The Terraform code is written by hand as part of the learning goal.
