# AWS Cloud Infrastructure & CI/CD Automation

A hands-on DevOps learning project using AWS, Terraform, Docker, Ansible, Git, and GitHub Actions.

## Architecture
Developer -> GitHub -> GitHub Actions (Docker build and Terraform validation)
Local machine -> Terraform -> AWS VPC -> public subnet -> EC2 Ubuntu -> Docker -> Nginx demo website

Ansible is an optional exercise to configure Docker on the EC2 server.

## Contents
- app/: static demo website and Dockerfile
- terraform/: AWS networking and EC2 infrastructure as code
- ansible/: example inventory and configuration playbook
- scripts/: local Docker deployment helper
- .github/workflows/: CI workflow

## Prerequisites
Install Git, Docker, Terraform 1.6+, AWS CLI v2, and optionally Ansible. Commands assume Ubuntu/WSL.

    git --version
    docker --version
    terraform version
    aws --version

## Run locally

    git clone https://github.com/Divakar042/aws-cloud-infrastructure-cicd.git
    cd aws-cloud-infrastructure-cicd
    docker build -t aws-devops-demo:local ./app
    docker run --rm -d --name aws-devops-demo -p 8081:80 aws-devops-demo:local

Open http://localhost:8081, then stop the container with:

    docker stop aws-devops-demo

Or run ./scripts/deploy.sh.

## Deploy to AWS

1. Configure your local AWS CLI credentials. Never put keys in source files.

       aws configure
       aws sts get-caller-identity

2. Set your public IPv4 as a /32 SSH CIDR. From the repository root:

       cd terraform
       cp terraform.tfvars.example terraform.tfvars

   Edit terraform.tfvars and replace the documentation IP with your real public IP/32. The real file is ignored by Git.

3. Review and deploy:

       terraform init
       terraform fmt -recursive
       terraform validate
       terraform plan
       terraform apply

4. Use the website_url output after apply. EC2 first boot may take a few minutes.

Terraform creates a VPC, public subnet, internet gateway, route table, security group, and EC2 instance in ap-south-1 by default. SSH is restricted to your configured IP; HTTP is public for the demo.

## Optional Ansible configuration

After deployment, copy ansible/inventory.ini.example to ansible/inventory.ini, replace the placeholder public IP and SSH key path, then run from the repository root:

    ansible-playbook -i ansible/inventory.ini ansible/playbook.yml

The playbook installs Docker from Ubuntu packages and enables its service.

## CI
GitHub Actions builds the Docker image and runs Terraform formatting and validation on pushes and pull requests to main. It does not deploy infrastructure and requires no AWS credentials.

## Clean up
From terraform/ run:

    terraform destroy

Review the destroy plan before confirming. Check the AWS console for remaining billable resources.

## Cost and security
- AWS usage may incur charges. Free-tier eligibility and prices depend on account, region, and current AWS pricing.
- EC2, EBS storage, public IPv4, and data transfer can be billable.
- Inspect terraform plan before apply and destroy resources after practice.
- Never commit AWS credentials, SSH private keys, real terraform.tfvars, or Terraform state.
- Never open SSH (port 22) to 0.0.0.0/0.
- This is a learning lab, not a production-hardened architecture.

## Learning outcomes
Practice Infrastructure as Code, AWS networking, EC2 provisioning, Docker image builds, Linux server configuration, Git workflows, and CI validation.

**Author:** Divakar
