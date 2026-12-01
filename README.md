# CloudShip 🚀

**A containerized FastAPI application deployed on AWS ECS Fargate using GitHub Actions CI/CD, Terraform, Amazon ECR, and GitHub OIDC authentication.**

CloudShip demonstrates an end-to-end DevOps workflow covering application testing, Docker image creation, automated deployment, cloud infrastructure provisioning, and application logging.

The application was successfully deployed to AWS ECS Fargate, and both API endpoints were verified against the live deployment. AWS resources were subsequently destroyed to avoid ongoing infrastructure charges.

## Architecture

```mermaid
flowchart TD
    A["Developer"] --> B["GitHub Repository"]
    B --> C["GitHub Actions CI"]
    C --> D["Pytest"]
    C --> E["Docker Build"]

    F["Manual Deployment Trigger"] --> G["GitHub Actions CD"]
    G --> H["GitHub OIDC"]
    H --> I["AWS IAM Role"]
    I --> J["Amazon ECR"]
    J --> K["AWS ECS Fargate"]
    K --> L["FastAPI Application"]
    L --> M["Amazon CloudWatch Logs"]

    N["Terraform"] --> O["AWS Infrastructure"]
    O --> J
    O --> K
    O --> M
```

## Technology Stack

| Category               | Technologies                 |
| ---------------------- | ---------------------------- |
| Application            | Python 3.13, FastAPI         |
| Testing                | Pytest, HTTPX                |
| Containerization       | Docker                       |
| CI/CD                  | GitHub Actions               |
| Container Registry     | Amazon ECR                   |
| Cloud Deployment       | AWS ECS Fargate              |
| Infrastructure as Code | Terraform                    |
| Authentication         | GitHub Actions OIDC, AWS IAM |
| Logging                | Amazon CloudWatch            |

## Key Features

- REST API developed using FastAPI.
- Automated application testing using Pytest.
- Docker image creation with a lightweight Python base image.
- Non-root container execution and Docker health checks.
- GitHub Actions CI pipeline for testing and image building.
- AWS deployment through a manually triggered GitHub Actions workflow, with automated build, image publishing and ECS deployment steps.
- Secure AWS authentication using OpenID Connect (OIDC), without storing long-lived AWS access keys in GitHub.
- Infrastructure provisioning using Terraform.
- Container image storage in Amazon ECR.
- ECS Fargate deployment without managing EC2 instances.
- Application log collection through Amazon CloudWatch.

## Application Endpoints

| Endpoint         | Description                            |
| ---------------- | -------------------------------------- |
| `/`              | Returns application information        |
| `/health`        | Application health check               |
| `/api/v1/status` | Returns application version and status |

### Example API Response

**Health Check**

```json
{
  "status": "healthy"
}
```

**Application Status**

```json
{
  "application": "CloudShip",
  "version": "1.0.0",
  "status": "running"
}
```

## CI/CD Workflow

CloudShip uses two GitHub Actions workflows.

### 1. Continuous Integration

Workflow: `.github/workflows/ci.yml`

Triggered automatically on:

- Push to the `main` branch.
- Pull requests targeting `main`.

Pipeline steps:

1. Checkout the source code.
2. Set up Python 3.13.
3. Install application and development dependencies.
4. Run Pytest test cases.
5. Build the Docker image.

### 2. AWS Continuous Deployment

Workflow: `.github/workflows/deploy.yml`

Triggered manually through GitHub Actions using `workflow_dispatch`.

Pipeline steps:

1. Checkout the repository.
2. Authenticate with AWS using GitHub OIDC.
3. Log in to Amazon ECR.
4. Build and push the Docker image tagged with the Git commit SHA.
5. Retrieve the existing ECS task definition.
6. Update the container image.
7. Register a new ECS task definition revision.
8. Update the ECS service.
9. Wait for ECS service stability.

## AWS Infrastructure

Terraform provisions the following AWS resources:

- VPC and public subnet.
- Internet Gateway and routing configuration.
- Security group with restricted inbound access.
- Amazon ECR repository.
- ECS cluster.
- ECS Fargate task definition and service.
- IAM execution role.
- GitHub Actions IAM deployment role.
- CloudWatch log group.

**Security:** GitHub Actions uses OIDC federation to assume an AWS IAM role. This avoids storing permanent AWS credentials in GitHub repository secrets.

## CloudWatch Logging

CloudShip integrates Amazon CloudWatch Logs with ECS Fargate.

The application container sends its logs to:

```text
Log Group: /ecs/cloudship
```

This allows application startup messages and container logs to be inspected for deployment verification and troubleshooting.

## Project Screenshots

### 1. GitHub Actions Deployment

Successful GitHub Actions AWS deployment workflow.

![GitHub Actions Deployment Success](docs/screenshots/github-actions-success.png)

### 2. AWS ECS Fargate

ECS service showing the running CloudShip task.

![ECS Running Service](docs/screenshots/ecs-running-service.png)

### 3. Amazon ECR

Docker image successfully pushed to the CloudShip ECR repository.

![Amazon ECR Image](docs/screenshots/ecr-image.png)

### 4. Amazon CloudWatch

Application container logs collected in CloudWatch.

![CloudWatch Logs](docs/screenshots/cloudwatch-logs.png)

### 5. Live API Verification

Successful responses from both deployed API endpoints.

![Live API Responses](docs/screenshots/live-api-response.png)

## Run Locally

### Prerequisites

- Python 3.13+
- Docker
- Git

### 1. Clone the repository

```bash
git clone https://github.com/GitWithKomal/CloudShip.git
cd CloudShip
```

### 2. Create and activate a virtual environment

**Windows CMD:**

```cmd
py -3.13 -m venv .venv
.venv\Scripts\activate
```

### 3. Install dependencies

```bash
python -m pip install -r requirements-dev.txt
```

### 4. Run tests

```bash
python -m pytest tests/ -v
```

### 5. Start the application

```bash
uvicorn app.main:app --reload
```

Open:

```text
http://127.0.0.1:8000
```

Interactive API documentation:

```text
http://127.0.0.1:8000/docs
```

## Build and Run with Docker

### Build the Docker image

```bash
docker build -t cloudship-api:local .
```

### Run the container

```bash
docker run -d -p 8000:8000 --name cloudship-api cloudship-api:local
```

### Test the health endpoint

```bash
curl http://localhost:8000/health
```

### Stop and remove the container

```bash
docker stop cloudship-api
docker rm cloudship-api
```

## Infrastructure Management

Terraform configuration is maintained in the `terraform/` directory.

Initialize Terraform:

```bash
terraform -chdir=terraform init
```

Validate the configuration:

```bash
terraform -chdir=terraform validate
```

Review infrastructure changes:

```bash
terraform -chdir=terraform plan
```

Provision infrastructure when intentionally performing a new AWS deployment:

```bash
terraform -chdir=terraform apply
```

**Cost consideration:** AWS resources can incur charges while they exist. Always destroy temporary infrastructure after testing:

```bash
terraform -chdir=terraform destroy
```

## Deployment Verification and Cleanup

CloudShip was successfully deployed to AWS ECS Fargate.

The following checks were completed against the live deployment:

| Verification               | Result                 |
| -------------------------- | ---------------------- |
| GitHub Actions deployment  | Successful             |
| GitHub OIDC authentication | Successful             |
| Docker image pushed to ECR | Successful             |
| ECS Fargate task           | Running                |
| CloudWatch log integration | Verified               |
| `/health` endpoint         | `healthy`              |
| `/api/v1/status` endpoint  | `running`              |
| Terraform cleanup          | 15 resources destroyed |

The temporary AWS infrastructure was destroyed after verification. The source code, workflows, Terraform configuration, and deployment evidence remain available in this repository.

## Repository Structure

```text
CloudShip/
│
├── .github/
│   └── workflows/
│       ├── ci.yml
│       ├── deploy.yml
│       └── oidc-diagnostic.yml
│
├── app/
│   └── main.py
│
├── tests/
│   └── test_main.py
│
├── terraform/
|   ├── .terraform.lock.hcl
│   ├── ecr.tf
│   ├── ecs.tf
│   ├── github_oidc.tf
│   ├── iam.tf
│   ├── logging.tf
│   ├── network.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── versions.tf
│
├── docs/
│   └── screenshots/
│       ├── github-actions-success.png
│       ├── ecs-running-service.png
│       ├── ecr-image.png
│       ├── cloudwatch-logs.png
│       └── live-api-response.png
│
├── .dockerignore
├── .gitignore
├── Dockerfile
├── requirements.txt
├── requirements-dev.txt
└── README.md
```

## What I Learned

Through CloudShip, I gained practical experience with:

- Building and testing REST APIs.
- Creating secure and lightweight Docker images.
- Automating CI/CD pipelines using GitHub Actions.
- Implementing GitHub OIDC authentication with AWS IAM.
- Provisioning AWS infrastructure using Terraform.
- Deploying containers using Amazon ECS Fargate.
- Managing container images through Amazon ECR.
- Collecting and inspecting application logs using CloudWatch.
- Verifying deployments and cleaning up temporary cloud infrastructure.

---

**Author:** Komal Nimje  
**GitHub:** [GitWithKomal](https://github.com/GitWithKomal)  
**Repository:** [CloudShip](https://github.com/GitWithKomal/CloudShip)
