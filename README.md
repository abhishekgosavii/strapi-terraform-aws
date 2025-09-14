# 🚀 Strapi CMS on AWS with Terraform

This repository contains **Infrastructure as Code (IaC)** to provision and deploy a **Strapi Backend CMS** on an **AWS EC2 instance** using **Terraform**.  
The setup also configures **Nginx reverse proxy** to serve Strapi securely.

---

## 📌 Features
- ⚙️ Automated infrastructure provisioning with **Terraform**
- 🗄️ Strapi CMS running on **EC2 (Ubuntu)**
- 🔄 **Nginx reverse proxy** for request forwarding
- 🔐 Secure **SSH access** with `.pem` key
- 📂 Project structure optimized for AWS deployments

---

## 🏗️ Project Structure

├── main.tf # Terraform configuration for EC2, Security Groups, etc.
├── userdata.sh # User-data script for instance setup (Node.js, Strapi, Nginx)
├── terraform.tfstate # Terraform state file (not committed)
├── terraform.tfstate.backup
├── .terraform/ # Terraform working directory
└── README.md # Documentation(here )


---

🛠️ Enhancements (working) 

Add RDS (PostgreSQL/MySQL) for Strapi database
Automate deployment with AWS CodePipeline
Containerize Strapi with Docker + ECS

Enable SSL with Let’s Encrypt (Certbot)
