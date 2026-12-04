# DevOps Project Architecture

## Infrastructure, CI/CD, GitOps and Observability

```mermaid
flowchart LR
    subgraph IaC["Infrastructure as Code (Terraform + S3 Remote State)"]
        TF["Terraform"] --> AWSInfra["VPC (Public/Private) | EKS | IAM/OIDC | ECR | Route53 & ACM"]
    end

    subgraph CICD["CI/CD & GitOps"]
        GH["GitHub Repo"] --> GHA["GitHub Actions (Gitleaks, Trivy, OIDC)"]
        GHA --> ECR["Amazon ECR"]
        GHA --> HELM["Helm Values (dev / prod)"]
        HELM --> ARGO["Argo CD (GitOps Sync)"]
    end

    subgraph EKS["AWS VPC - Amazon EKS"]
        USER(["User"]) --> R53["Route53 + ExternalDNS"]
        R53 --> ALB["AWS ALB (ACM TLS)"]
        ALB --> ENVOY["frontend-proxy (Envoy)"]
        ENVOY --> MS["Microservices (Go, Java, Python + OTel Demo) [HPA 1-5 & PDB]"]
        IRSA["IRSA / Pod Identity"] --> SM["AWS Secrets Manager"]
        ESO["External Secrets Operator"] --> SM
    end

    subgraph OBS["Observability"]
        OTEL["OTel Collector"] --> PROM["Prometheus (Metrics)"]
        OTEL --> LOKI["Loki (Logs)"]
        OTEL --> TEMPO["Tempo (Traces)"]
        PROM --> GRAF["Grafana (SLOs & Alertmanager)"]
        LOKI --> GRAF
        TEMPO --> GRAF
    end

    ARGO --> MS
    MS --> OTEL
```
