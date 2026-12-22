# terraform-first-ec2

Launches an EC2 instance with Terraform against **floci**, a free local AWS emulator, so no AWS account or cost is needed.

## Tech stack
Terraform, AWS CLI, floci, Docker, WSL2 (Ubuntu)

## Prerequisites
- Docker running
- Terraform and AWS CLI installed
- floci installed: `curl -fsSL https://floci.io/install.sh | sh`

## Run it
```bash
floci start
eval $(floci env)
terraform init
terraform plan
terraform apply
terraform destroy   # clean up when done
```

## What it does
- Points the Terraform AWS provider at floci (`localhost:4566`)
- Launches one EC2 instance, which floci runs as a Docker container
- Outputs the instance ID

## What I learned
- Infrastructure as code and the Terraform workflow: init, plan, apply, destroy
- Creating an IAM user with a least-privilege policy
- Testing cloud infrastructure locally without cost# terraform-first-ec2
