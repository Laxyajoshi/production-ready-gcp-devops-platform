# Production-Ready GCP DevOps Platform

A production-style DevOps portfolio project demonstrating automated application deployment on Google Cloud Platform (GCP) using Terraform, Docker, Kubernetes, and Cloud Build.

The project implements Infrastructure as Code (IaC), containerization, automated CI/CD, Kubernetes workload management, and monitoring.

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[Cloud Build Trigger]
    C --> D[Build Docker Image]
    D --> E[Artifact Registry]
    E --> F[Deploy to GKE]
    F --> G[GKE Autopilot Cluster]
    G --> H[Flask Application]
    G --> I[Cloud Logging]
    G --> J[Cloud Monitoring]
```

## Technology Stack

| Category | Technology |
|---|---|
| Cloud Platform | Google Cloud Platform |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Orchestration | Kubernetes |
| Managed Kubernetes | GKE Autopilot |
| CI/CD | Google Cloud Build |
| Container Registry | Artifact Registry |
| Application | Python, Flask |
| Application Server | Gunicorn |
| Monitoring | GKE Monitoring, Kubernetes Metrics |
| Logging | Cloud Logging |
| Source Control | Git, GitHub |

## Project Features

- Infrastructure provisioning using Terraform.
- Custom GCP VPC and subnet configuration.
- GKE Autopilot cluster deployment.
- Docker-based Flask application.
- Automated CI/CD pipeline using Cloud Build.
- Container image storage in Artifact Registry.
- Automated Kubernetes deployment after GitHub changes.
- Kubernetes readiness and liveness probes.
- Horizontal Pod Autoscaler (HPA) configuration.
- Kubernetes RBAC for deployment permissions.
- Application logs collected in Cloud Logging.
- CPU and memory monitoring using Kubernetes metrics.

## GCP Infrastructure

The project uses the following GCP resources:

- **VPC:** `devops-platform-vpc`
- **Subnet:** `devops-platform-subnet`
- **Region:** `us-central1`
- **GKE Cluster:** `devops-platform-gke`
- **Cluster Type:** GKE Autopilot
- **Artifact Registry:** `devops-platform-repo`
- **Kubernetes Namespace:** `devops-platform`

Terraform is used to provision the VPC, subnet, and GKE cluster.

## Application

The application is developed using Python Flask and served through Gunicorn.

### Available Endpoints

| Endpoint | Description |
|---|---|
| `/` | Application welcome message and status |
| `/health` | Application health check |
| `/version` | Application version |

The application listens on port `8080`.

## CI/CD Pipeline

The CI/CD pipeline is integrated with the GitHub repository using Google Cloud Build.

### Pipeline Workflow

1. Developer pushes code changes to the `main` branch.
2. Cloud Build trigger detects the GitHub update.
3. Cloud Build builds the Docker image.
4. The image is pushed to Artifact Registry.
5. Cloud Build connects to the GKE cluster.
6. The Kubernetes Deployment is updated with the new image.
7. Kubernetes rollout status is checked to verify deployment completion.

The image is tagged using the Git commit's short SHA, helping identify which source revision was deployed.

## Kubernetes Configuration

The application runs inside the `devops-platform` namespace.

Kubernetes resources include:

- Deployment
- ClusterIP Service
- Horizontal Pod Autoscaler
- Readiness Probe
- Liveness Probe
- Namespaced RBAC Role and RoleBinding

### Autoscaling Configuration

The HPA is configured with:

- Minimum replicas: 1
- Maximum replicas: 2
- CPU utilization target: 70%

Autoscaling is configured, but high-load scaling has not been artificially tested.

## Monitoring and Logging

The project uses GKE's managed monitoring and logging integrations.

Monitoring verification includes:

- Pod CPU and memory usage using `kubectl top pods`.
- HPA status using `kubectl get hpa`.
- Deployment and pod health using `kubectl get deployments,pods`.
- Application logs using `kubectl logs`.
- Workload log collection through Cloud Logging.

## Deployment Verification

Useful commands for checking the application:

```bash
kubectl get deployments,pods -n devops-platform
```

```bash
kubectl get services -n devops-platform
```

```bash
kubectl get hpa -n devops-platform
```

```bash
kubectl top pods -n devops-platform
```

```bash
kubectl rollout status deployment/devops-platform-app -n devops-platform
```

```bash
kubectl logs deployment/devops-platform-app -n devops-platform
```

To test the application locally through Kubernetes port forwarding:

```bash
kubectl port-forward service/devops-platform-service 8090:80 -n devops-platform
```

Then open:

- http://localhost:8090/
- http://localhost:8090/health
- http://localhost:8090/version

## Repository Structure

```text
production-ready-gcp-devops-platform/
│
├── application/
│   ├── app.py
│   └── requirements.txt
│
├── docker/
│   └── Dockerfile
│
├── kubernetes/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── hpa.yaml
│   └── cloudbuild-deployer-rolebinding.yaml
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── gke.tf
│
├── cloudbuild.yaml
├── .dockerignore
└── README.md
```

## Security and Best Practices

- Infrastructure managed using Terraform.
- Dedicated Cloud Build service account.
- Kubernetes namespace-scoped RBAC permissions.
- Containerized application deployment.
- Kubernetes health probes.
- Resource requests and limits configured for the application.
- Git-based image version identification.

## Project Scope and Future Improvements

This is a hands-on DevOps portfolio project demonstrating core GCP and Kubernetes deployment workflows.

Potential future improvements include:

- Custom Cloud Monitoring dashboards and alert policies.
- Automated rollback strategies.
- HTTPS ingress and domain configuration.
- Secret management integration.
- Automated application testing in CI/CD.
- Load testing and autoscaling validation.

## Author

**Lakshya Joshi**

Cloud & DevOps Engineer | GCP | Terraform | Docker | Kubernetes | CI/CD

GitHub: https://github.com/Laxyajoshi