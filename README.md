# 🏗️ Three-Tier AWS Architecture

![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazon-aws)
![Terraform](https://img.shields.io/badge/IaC-Terraform-purple?logo=terraform)
![Status](https://img.shields.io/badge/Status-Live-brightgreen)
![Domain](https://img.shields.io/badge/Live-rameshcloud.online-blue)

A production-grade, highly available **Three-Tier AWS Architecture** built with full network isolation, auto scaling, monitoring, and SSL — deployed at **[rameshcloud.online](https://rameshcloud.online)**.

---

## 🌐 Live Demo

**[https://rameshcloud.online](https://rameshcloud.online)**

![Website Live](screenshots/31-website-https.png)

---

## 🏛️ Architecture Overview

```
                          Internet
                              │
                    ┌─────────▼─────────┐
                    │   Route 53 DNS     │
                    │  rameshcloud.online│
                    └─────────┬─────────┘
                              │
                    ┌─────────▼─────────┐
                    │  ACM SSL Cert      │
                    │  HTTPS / Port 443  │
                    └─────────┬─────────┘
                              │
              ┌───────────────▼───────────────┐
              │   Application Load Balancer    │
              │   (Public Subnets 1a + 1b)     │
              └───────────┬───────────────────┘
                          │
          ┌───────────────┴───────────────┐
          │                               │
┌─────────▼─────────┐         ┌──────────▼────────┐
│  App Server 1      │         │  App Server 2      │
│  Private App 1a    │         │  Private App 1b    │
│  (Auto Scaling)    │         │  (Auto Scaling)    │
└─────────┬─────────┘         └──────────┬─────────┘
          │                               │
          └───────────────┬───────────────┘
                          │
              ┌───────────▼───────────┐
              │     RDS MySQL 8.0      │
              │  Private DB Subnets    │
              └───────────────────────┘
```

---

## ☁️ AWS Services Used

| Category | Service | Purpose |
|----------|---------|---------|
| **Networking** | VPC | Isolated network with custom CIDR 10.0.0.0/16 |
| **Networking** | Subnets (6) | Public, Private App, Private DB across 2 AZs |
| **Networking** | Internet Gateway | Public internet access |
| **Networking** | NAT Gateway | Private subnet outbound internet |
| **Networking** | Route Tables | Traffic routing rules |
| **Networking** | VPC Endpoints (4) | Private access to S3, SSM, SSMMessages, EC2Messages |
| **Compute** | EC2 | App servers and Bastion host |
| **Compute** | Launch Template | Standardized instance configuration |
| **Compute** | Auto Scaling Group | Automatic scaling (min:1, desired:2, max:4) |
| **Load Balancing** | Application Load Balancer | HTTP/HTTPS traffic distribution |
| **Load Balancing** | Target Group | Health-checked instance pool |
| **Database** | RDS MySQL 8.0 | Managed relational database |
| **Security** | Security Groups | Layered firewall rules |
| **Security** | SSM Session Manager | Keyless private instance access |
| **Security** | ACM | SSL/TLS certificate management |
| **DNS** | Route 53 | Domain routing to ALB |
| **Monitoring** | CloudWatch | Metrics, alarms, and dashboard |
| **Alerting** | SNS | Email notifications for alarms |
| **Backup** | RDS Automated Backup | 7-day backup retention |
| **IaC** | Terraform | Full infrastructure as code |

---

## 📁 Repository Structure

```
aws-3tier-architecture/
├── README.md
├── screenshots/
└── terraform/
    ├── main.tf              # VPC, Subnets, IGW, NAT, Endpoints
    ├── variables.tf         # All configurable variables
    ├── security_groups.tf   # All security groups
    ├── ec2_alb_asg.tf       # EC2, ALB, Auto Scaling
    ├── rds.tf               # RDS MySQL
    ├── monitoring_dns.tf    # CloudWatch, SNS, ACM, Route53
    └── outputs.tf           # Key output values
```

---

## 🚀 Deploy with Terraform

```bash
git clone https://github.com/ramesh-ejjigani/aws-3tier-architecture.git
cd aws-3tier-architecture/terraform
terraform init
terraform plan
terraform apply
```

---

## 📸 Screenshots

### 🌐 Networking

**VPC — ramesh-3tier-vpc**
![VPC](screenshots/08-vpc.png)

**6 Subnets across 2 Availability Zones**
![Subnets](screenshots/11-subnets.png)

**Route Tables (Public + Private)**
![Route Tables](screenshots/12-route-tables.png)

**Internet Gateway**
![IGW](screenshots/13-igw.png)

**NAT Gateway**
![NAT](screenshots/15-nat-gateway.png)

**VPC Endpoints (S3, SSM, SSMMessages, EC2Messages)**
![Endpoints](screenshots/16-vpc-endpoints.png)

---

### 🖥️ Compute

**EC2 Instances — All Running**
![EC2](screenshots/17-ec2-instances.png)

**Launch Template**
![Launch Template](screenshots/18-launch-template.png)

**Security Groups**
![Security Groups](screenshots/19-security-groups.png)

---

### ⚖️ Load Balancing

**Application Load Balancer — Active**
![ALB](screenshots/20-alb.png)

**Target Group — ramesh-app-tg**
![Target Group](screenshots/21-target-group.png)

---

### 📈 Auto Scaling

**Auto Scaling Group — Healthy**
![ASG](screenshots/22-asg-healthy.png)

---

### 🗄️ Database

**RDS MySQL — Available**
![RDS](screenshots/23-rds-available.png)

---

### 📊 Monitoring & Alerting

**CloudWatch Overview — All Services**
![CloudWatch Overview](screenshots/24-cloudwatch-overview.png)

**CloudWatch Alarms (6 configured)**
![Alarms 1](screenshots/25-cloudwatch-alarms-1.png)
![Alarms 2](screenshots/26-cloudwatch-alarms-2.png)

**CloudWatch Dashboard**
![Dashboard](screenshots/06-cloudwatch-dashboard.png)

---

### 🔒 SSL & DNS

**ACM Certificate — Issued**
![ACM](screenshots/30-acm-issued.png)

**Route 53 — 1 Hosted Zone**
![Route53](screenshots/07-route53.png)

---

### 🌐 Live Website

**Portfolio live at rameshcloud.online with HTTPS**
![Website HTTPS](screenshots/31-website-https.png)

---

## 📝 Resume Bullet Points

```
Three-Tier AWS Architecture | AWS, Terraform
• Designed production-grade 3-tier architecture on AWS with
  custom VPC (10.0.0.0/16), 6 subnets across 2 AZs with full
  public/private network isolation

• Implemented high availability using ALB + Auto Scaling Group
  (min:1, desired:2, max:4) with 70% CPU target tracking policy

• Secured private EC2 instances using SSM Session Manager with
  4 VPC endpoints eliminating bastion host requirement

• Configured RDS MySQL 8.0 in private subnet with 7-day
  automated backup retention for disaster recovery

• Built CloudWatch monitoring with 6 alarms and SNS email
  alerting across EC2, ALB, RDS, and ASG metrics

• Deployed portfolio at rameshcloud.online with Route 53,
  ACM SSL, and HTTP→HTTPS redirect via ALB listeners

• Automated entire infrastructure as code using Terraform
  across 7 modular .tf files
```

---

## 👨‍💻 Author

**Ramesh Ejjigani**
Cloud & DevOps Engineer
📍 Hyderabad, India
🌐 [rameshcloud.online](https://rameshcloud.online)
💼 [LinkedIn](https://linkedin.com/in/ramesh-ejjigani)
🐙 [GitHub](https://github.com/ramesh-ejjigani)

---

## 📄 License

MIT License
