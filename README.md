# Wisecow Application – Docker & Kubernetes Deployment with CI/CD

## Project Overview

This project demonstrates the containerization and Kubernetes deployment of the Wisecow application using Docker, Kubernetes (K3s), AWS EC2, and GitHub Actions.

The project also implements automated Docker image building and publishing through a CI/CD pipeline.

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud infrastructure |
| Ubuntu Linux | Operating system |
| Docker | Application containerization |
| Docker Hub | Container image registry |
| Kubernetes (K3s) | Container orchestration |
| GitHub Actions | CI/CD automation |
| Traefik | Ingress controller |
| Bash | Health monitoring scripts |

## Architecture

Developer → GitHub Repository → GitHub Actions → Docker Build → Docker Hub → Kubernetes (K3s) → Wisecow Application

## Project Structure

```text
wisecow-devops-assessment/
│
├── .github/
│   └── workflows/
│       └── docker-build.yml
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
│
├── scripts/
│   ├── system-health-monitor.sh
│   └── app-health-check.sh
│
├── Dockerfile
├── wisecow.sh
├── README.md
└── LICENSE
```

## 1. Docker Implementation

- Created a Dockerfile for the Wisecow application.
- Built the application image.
- Published Docker images to Docker Hub.
- Maintained `v1` and `latest` image tags.

Docker Hub Repository:

https://hub.docker.com/r/swamy2088/wisecow

Pull the image:

```bash
docker pull swamy2088/wisecow:latest
```

## 2. Kubernetes Deployment

Deployed the Wisecow application using Kubernetes (K3s).

Implemented:

- Kubernetes Deployment.
- NodePort Service.
- Traefik Ingress configuration.
- Pod health monitoring.

Apply Kubernetes manifests:

```bash
kubectl apply -f k8s/
```

Verify deployment:

```bash
kubectl get nodes
kubectl get pods
kubectl get deployments
kubectl get services
kubectl get ingress
```

Application Service:

- Service Type: NodePort
- Container Port: 4499
- NodePort: 30499

Application URL:

http://13.221.95.215

## 3. CI/CD Pipeline – GitHub Actions

Implemented GitHub Actions to automate Docker image creation and publishing.

Pipeline workflow:

1. Developer pushes code to the main branch.
2. GitHub Actions triggers automatically.
3. Repository is checked out.
4. Docker Buildx is configured.
5. GitHub Actions authenticates with Docker Hub.
6. Docker image is built.
7. Image is pushed to Docker Hub.

### GitHub Secrets

The following repository secrets are configured:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

Workflow triggers:

- Push to main branch.
- Manual workflow execution.

## 4. Health Monitoring

Created Bash scripts for application and infrastructure monitoring.

### System Health Monitor

File: `scripts/system-health-monitor.sh`

Monitors:

- CPU utilization.
- Memory utilization.
- Disk utilization.
- Running processes.

Execute:

```bash
chmod +x scripts/system-health-monitor.sh
./scripts/system-health-monitor.sh
```

### Application Health Check

File: `scripts/app-health-check.sh`

Checks application availability using curl.

Execute:

```bash
chmod +x scripts/app-health-check.sh
./scripts/app-health-check.sh
```

## 5. Project Validation

The following results were observed during implementation:

| Component | Status |
|---|---|
| Docker image build | Successful |
| Docker Hub image push | Successful |
| Kubernetes deployment | Successful |
| Kubernetes pod | Running |
| NodePort service | Configured |
| Traefik Ingress | Configured |
| GitHub Actions pipeline | Successful |
| Application health check | Healthy |

## 6. Additional Challenge – Secure TLS

Secure TLS communication was identified as an optional challenge goal.

TLS configuration is not included in the current implementation.

## Conclusion

Successfully containerized and deployed the Wisecow application using Docker and Kubernetes on AWS EC2.

Implemented a GitHub Actions CI/CD pipeline to automate Docker image building and publishing to Docker Hub.

This project demonstrates practical implementation of containerization, Kubernetes orchestration, CI/CD automation, and basic application health monitoring.

---

**GitHub Repository:**  
https://github.com/swamyyathin14/wisecow-devops-assessment

**Docker Hub:**  
https://hub.docker.com/r/swamy2088/wisecow


