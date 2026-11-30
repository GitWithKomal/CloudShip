# CloudShip

A secure, cloud-native deployment project demonstrating containerization,
automated CI/CD, infrastructure as code, and deployment on AWS ECS Fargate.

## Project Overview

CloudShip is a FastAPI application packaged as a Docker container.
The project is designed to demonstrate an automated build and deployment
workflow using GitHub Actions and AWS services.

## Technology Stack

- Python 3.13
- FastAPI
- Pytest
- Docker
- GitHub Actions
- AWS ECS Fargate
- Amazon ECR
- Terraform
- Amazon CloudWatch

## Application Endpoints

| Endpoint | Description |
|---|---|
| `/` | Application information |
| `/health` | Health check |
| `/api/v1/status` | Application status |

## Run Locally

Install dependencies:

```bash
pip install -r requirements-dev.txt