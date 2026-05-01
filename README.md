# Enterprise AWS VPC Architecture

This repository contains the Infrastructure as Code (IaC) to deploy a highly available, enterprise-grade Virtual Private Cloud (VPC) in AWS using Terraform. 

## 🏗️ Architecture Overview

Unlike the default AWS VPC, this architecture is designed for production workloads, prioritizing security and high availability by splitting resources across multiple Availability Zones (AZs).

* **VPC CIDR:** `10.0.0.0/16`
* **Region:** `us-east-1` (N. Virginia)
* **High Availability:** Infrastructure is deployed evenly across `us-east-1a` and `us-east-1b`.

### Network Topology
* **2x Public Subnets:** Connected to an Internet Gateway via a custom Route Table. Designed for front-end web servers and Load Balancers.
* **2x Private Subnets:** Completely isolated from the public internet. Designed for secure backend application servers and relational databases (RDS).
* **Internet Gateway:** Attached to the VPC to provide internet access to the public subnets.

## 🛠️ Technologies Used
* **Cloud Provider:** Amazon Web Services (AWS)
* **Infrastructure as Code:** Terraform (HCL)

## 🚀 Deployment Instructions

### Prerequisites
1. [Terraform](https://developer.hashicorp.com/terraform/downloads) installed locally.
2. [AWS CLI](https://aws.amazon.com/cli/) installed and configured with appropriate IAM credentials (`aws configure`).


### Execution Steps
1. Clone this repository to your local machine.
2. Initialize the Terraform working directory:
   ```bash
3. terraform init
4. terraform plan
5. terraform apply

   

