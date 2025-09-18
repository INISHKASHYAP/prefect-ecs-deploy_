# Prefect Worker on AWS ECS with Terraform

## Purpose
This project provisions AWS infrastructure using Terraform to run a Prefect worker on Amazon ECS with the Fargate launch type.  
The setup demonstrates Infrastructure as Code (IaC), container orchestration, IAM role configuration, and integration with Prefect Cloud.

> **Note**: Since my Prefect Cloud account is on the free tier, I don’t have access to custom work pools.  
> Therefore, I used **Prefect Managed Infrastructure** for running flows.  
> The ECS setup here demonstrates the IaC and deployment skills as required by the assignment.

---

## Infrastructure Components
- **VPC (10.0.0.0/16)** with:
  - 3 public and 3 private subnets across multiple AZs
  - NAT Gateway for private subnet outbound traffic
  - DNS hostnames enabled
- **ECS Cluster**: `prefect-cluster`
- **Service Discovery**: private DNS namespace `default.prefect.local`
- **IAM Roles**:
  - `prefect-task-execution-role` with:
    - `AmazonECSTaskExecutionRolePolicy`
    - Secrets Manager read access
- **Secrets Manager**:
  - Stores the Prefect API Key
- **ECS Task & Service**:
  - Fargate task running `prefecthq/prefect:2-latest`
  - Configured with Prefect environment variables
  - Named `dev-worker`

---

## Deployment Instructions

### 1. Prerequisites
- AWS Account + IAM user with admin permissions
- AWS CLI configured (`aws configure`)
- Terraform >= 1.2.0 installed
- Prefect Cloud account + API Key

### 2. Clone the Repo
```bash
git clone <your-repo-url>
cd Prefect 
```

### 3. Initialize Terraform
```
terraform init
```

### 4. Deploy the infrastructure
```
terraform apply
```
### Verification
#### Go to AWS ECS > Clusters > prefect-cluster to confirm the worker is running.

#### Check Secrets Manager for the prefect-api-key.

#### In Prefect Cloud, verify that the worker is registered in the ecs-work-pool.


### Cleanup
To destroy all resources:

```
terraform destroy
```

#### Feel free to connect:
```

 Author: Inish Kashyap
 GitHub: inishkashyap
 Email: inishkash@gmail.com
```

