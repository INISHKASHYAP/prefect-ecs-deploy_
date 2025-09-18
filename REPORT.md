# DevOps Assignment Report

## Tool Choice
I chose **Terraform** over CloudFormation because:
- Terraform is **cloud-agnostic**, reusable across AWS, GCP, Azure.
- Provides a cleaner **modular structure** and better state management.
- Widely adopted in industry for DevOps workflows.

## Approach
- Designed the network layer (VPC, subnets, NAT, IGW).
- Provisioned ECS cluster with Fargate launch type.
- Created IAM roles with least privilege (task execution role).
- Stored Prefect API Key securely in AWS Secrets Manager.
- Deployed an ECS Fargate task running the Prefect worker container.
- Outputs include ECS cluster ARN and Secrets Manager secret ARN.

## Limitations
- My Prefect Cloud account is on the **free tier**, which does not allow **custom work pools**.
- Because of this, I could not directly attach the ECS worker to Prefect Cloud.
- Instead, I verified that flows run successfully using **Prefect Managed Infrastructure**.

## Key Learnings
- Learned how **VPC networking** (public/private subnets, NAT gateways) underpins secure ECS deployments.
- Practiced **IAM role design** for containerized applications.
- Gained hands-on experience with **Terraform’s declarative IaC** workflow.
- Understood how Prefect integrates with external infrastructure and cloud workers.

## Challenges & Resolutions
- **Terraform errors** with ECS cluster `settings` block → fixed by using `setting` instead of `settings`.
- **Secrets Manager references** missing → corrected by explicitly declaring the resource in `secrets.tf`.
- **VPC NAT gateway argument** (`vpc = true`) deprecated → fixed by removing it.

## Suggestions for Improvement
- Enable **auto-scaling** for the worker tasks to handle variable workloads.
- Integrate **CloudWatch alarms + SNS** for monitoring and alerting.
- Add **CI/CD pipeline** for automated Terraform deployments (using GitHub Actions).
- Explore **Prefect Agents on ECS** once custom work pools are available.

## Demo
- **Terraform provisioning screenshots** (VPC, ECS, IAM, Secrets Manager).
- **ECS task logs** in CloudWatch.
- **Flows running on Prefect Managed Infrastructure**.

---
