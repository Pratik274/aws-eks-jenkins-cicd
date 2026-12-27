# End-to-End DevOps Project

GitHub to Jenkins to Docker to Amazon ECR to Amazon EKS.

## Tools
Linux, AWS, Docker, Terraform, Jenkins and Kubernetes.

## Current Status
- Day 1: Dockerized Nginx application completed.
- Day 2: Docker Compose, bridge network and volume persistence tested.
- Day 3: Kubernetes namespace, ConfigMap, Deployment and Service tested on kind with self-healing.
- Day 4: Terraform code for VPC, ECR, IAM role and Jenkins EC2 validated.
- Day 5: VPC, ECR and Jenkins EC2 created on AWS with Terraform remote state in S3.
- Day 6: Jenkins configured on EC2 with Docker, kubectl and IAM role access to ECR.
- Day 7: Jenkins pipeline added to build Docker image and push it to ECR.
- Day 8: Terraform code for NAT Gateway, EKS cluster, worker nodes and add-ons validated.
- Day 9: EKS cluster created with Terraform and application deployed from ECR; Jenkins pipeline now deploys to EKS.
- Day 10: ALB Ingress with public URL, HPA autoscaling with Metrics Server, rollback tested.
