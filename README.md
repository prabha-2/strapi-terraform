# Terraform – Strapi Application on AWS

## Overview
This project provisions AWS infrastructure using Terraform to deploy a Dockerized Strapi application on a private EC2 instance, exposed via an Application Load Balancer.

Infrastructure is fully automated using Infrastructure as Code (IaC).

---

## Architecture
- Custom VPC
- Public Subnets (ALB)
- Private Subnets (EC2)
- Internet Gateway
- Application Load Balancer (HTTP)
- Target Group (port 1337)
- EC2 instance running Dockerized Strapi
- Security Groups for ALB and EC2

---

## Tech Stack
- AWS (EC2, VPC, ALB)
- Terraform
- Docker
- Strapi CMS

---

## Deployment Steps

```bash
terraform init
terraform plan
terraform apply

## Application Access

After successful deployment, Terraform outputs the ALB DNS name.

Example:
http://<alb-dns-name>


Accessing this URL opens the Strapi application via the Application Load Balancer.

Outputs
- alb_dns_name – Public DNS of the Application Load Balancer