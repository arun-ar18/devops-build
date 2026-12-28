# E-Commerce Application – DevOps Project

## Project Overview

This project demonstrates an end-to-end DevOps implementation for deploying an E-Commerce web application using Docker, Jenkins, GitHub, Docker Hub and AWS EC2.

## Live Application

**Production URL:** http://13.60.162.93/

## Project Documentation

[View Complete Project Implementation Report](docs/Ecommerce_DevOps_Project.pdf)

## Technology Stack

- Git and GitHub
- Docker and Docker Compose
- Docker Hub
- Jenkins
- GitHub Webhooks
- AWS EC2
- Ubuntu Linux
- Nginx
- UptimeRobot

## CI/CD Workflow

Developer → GitHub → GitHub Webhook → Jenkins → Docker Build → Docker Hub → AWS EC2 → E-Commerce Application

### Development Pipeline

- Uses the `dev` branch.
- Jenkins builds the development Docker image.
- Publishes the image to `arunar86/ecommerce-dev`.

### Production Pipeline

- Uses the `master` branch.
- Jenkins builds the production Docker image.
- Publishes the image to `arunar86/ecommerce-prod`.
- Connects to AWS EC2 through SSH.
- Deploys the production container on port 80.

## AWS Deployment

- Operating System: Ubuntu Server 24.04 LTS
- Instance Type: t3.micro
- Region: eu-north-1
- Web Server: Nginx
- Application Port: 80

## Monitoring

- Docker HEALTHCHECK monitors container health.
- UptimeRobot monitors the public application endpoint.
- Email alert testing completed successfully.

## Docker Images

| Environment | Docker Image | Visibility |
|---|---|---|
| Development | arunar86/ecommerce-dev:latest | Public |
| Production | arunar86/ecommerce-prod:latest | Private |

## Project Screenshots

### 1. Live E-Commerce Application

![Live Application](docs/screenshots/1.%20Live%20E-commerce%20application.png)

### 2. GitHub Development Branch

![GitHub Dev](docs/screenshots/2.1%20GitHub%20repository%20-%20Dev.png)

### 3. GitHub Production Branch

![GitHub Master](docs/screenshots/2.1%20GitHub%20repository%20-%20Master.png)

### 4. Docker Hub Development Repository

![Docker Hub Dev](docs/screenshots/3.%20Docker%20Hub%20Dev%20repository.png)

### 5. Docker Hub Production Repository

![Docker Hub Prod](docs/screenshots/4.%20Docker%20Hub%20Prod%20repository.png)

### 6. Jenkins Development Pipeline

![Jenkins Dev](docs/screenshots/5.%20Jenkins%20Dev%20pipeline%20success.png)

### 7. Jenkins Production Pipeline

![Jenkins Prod](docs/screenshots/6.%20Jenkins%20Prod%20pipeline%20success.png)

### 8. GitHub Webhook Successful Delivery

![GitHub Webhook](docs/screenshots/7.%20GitHub%20Webhook%20successful%20delivery.png)

### 9. AWS EC2 Instance

![AWS EC2](docs/screenshots/8.%20AWS%20EC2%20instance%20details.png)

### 10. Healthy Docker Container

![Docker Health](docs/screenshots/9.%20EC2%20docker%20ps%20showing%20healthy.png)

### 11. HTTP 200 Response

![HTTP 200](docs/screenshots/10.%20HTTP%20200%20response.png)

### 12. UptimeRobot Monitoring

![UptimeRobot](docs/screenshots/11.UptimeRobot%20dashboard.png)

