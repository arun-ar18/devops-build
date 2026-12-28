# E-Commerce Application – DevOps Project

## Project Overview

This project demonstrates an end-to-end DevOps implementation for deploying an E-Commerce web application using Docker, Jenkins, GitHub, Docker Hub and AWS EC2.

The project covers containerization, CI/CD automation, production deployment and application monitoring.

## Live Application

**Production URL:** http://13.60.162.93/

## Project Documentation

📄 [View Complete Project Implementation Report](docs/Ecommerce_DevOps_Project.pdf)

The report includes implementation steps, configuration details, screenshots and deployment verification.

## Technology Stack

| Technology | Purpose |
|---|---|
| Git & GitHub | Source code management |
| Docker | Application containerization |
| Docker Hub | Docker image registry |
| Jenkins | CI/CD automation |
| GitHub Webhooks | Automatic pipeline triggers |
| AWS EC2 | Cloud deployment |
| Ubuntu Linux | Server operating system |
| Nginx | Web server |
| UptimeRobot | External application monitoring |

## Project Architecture

Developer → GitHub → GitHub Webhook → Jenkins → Docker Build → Docker Hub → AWS EC2 → E-Commerce Application

## Git Branch Strategy

| Branch | Purpose |
|---|---|
| dev | Development pipeline |
| master | Production pipeline |

## Docker Images

| Environment | Image | Access |
|---|---|---|
| Development | arunar86/ecommerce-dev:latest | Public |
| Production | arunar86/ecommerce-prod:latest | Private |

## CI/CD Workflow

### Development Pipeline

1. Push changes to the dev branch.
2. GitHub webhook triggers Jenkins.
3. Jenkins checks out the source code.
4. Docker image is built.
5. Image is pushed to Docker Hub.

### Production Pipeline

1. Push changes to the master branch.
2. GitHub webhook triggers Jenkins.
3. Jenkins builds the production Docker image.
4. Image is pushed to the private Docker Hub repository.
5. Jenkins connects to AWS EC2 using SSH.
6. The latest image is pulled and deployed.
7. The application runs through Nginx on port 80.

## AWS Deployment Details

- Cloud Provider: AWS
- Service: EC2
- Operating System: Ubuntu Server 24.04 LTS
- Instance Type: t3.micro
- Region: eu-north-1
- Application Port: 80

## Monitoring and Health Checks

- Docker HEALTHCHECK monitors the application container.
- UptimeRobot monitors the public application endpoint.
- Email alert testing was completed successfully.

## Repository Structure

```text
devops-build/
├── build/
├── docs/
│   └── Ecommerce_DevOps_Project.pdf
├── Dockerfile
├── docker-compose.yml
├── build.sh
├── deploy.sh
├── .dockerignore
└── README.md

---

## Project Screenshots

### 1. Live E-Commerce Application
![Live Application](<docs/screenshots/1. Live E-commerce application.png>)

### 2. GitHub Repository – Development Branch
![GitHub Dev](<docs/screenshots/2.1 GitHub repository - Dev.png>)

### 3. GitHub Repository – Production Branch
![GitHub Master](<docs/screenshots/2.1 GitHub repository - Master.png>)

### 4. Docker Hub – Development Repository
![Docker Hub Dev](<docs/screenshots/3. Docker Hub Dev repository.png>)

### 5. Docker Hub – Production Repository
![Docker Hub Prod](<docs/screenshots/4. Docker Hub Prod repository.png>)

### 6. Jenkins – Development Pipeline Success
![Jenkins Dev](<docs/screenshots/5. Jenkins Dev pipeline success.png>)

### 7. Jenkins – Production Pipeline Success
![Jenkins Prod](<docs/screenshots/6. Jenkins Prod pipeline success.png>)

### 8. GitHub Webhook Successful Delivery
![GitHub Webhook](<docs/screenshots/7. GitHub Webhook successful delivery.png>)

### 9. AWS EC2 Instance Details
![AWS EC2](<docs/screenshots/8. AWS EC2 instance details.png>)

### 10. Production Docker Container – Healthy
![Docker Health](<docs/screenshots/9. EC2 docker ps showing healthy.png>)

### 11. HTTP 200 Response
![HTTP Response](<docs/screenshots/10. HTTP 200 response.png>)

### 12. UptimeRobot Monitoring Dashboard
![UptimeRobot](<docs/screenshots/11.UptimeRobot dashboard.png>)

---
