# Terraform Multi-Environment AWS Infrastructure

A reusable Terraform configuration that deploys an EC2 instance into separate **Development**, **Staging**, and **Production** environments using one shared module.

## Architecture

~~~text
              Environment root modules
             /          |           \
           DEV        STAGING       PROD
             \          |           /
                Shared EC2 module
                       |
                  AWS EC2 instance
~~~

Each environment has its own Terraform root configuration and example variable file. The shared module defines the EC2 resource and its tags.

## Technology

- Terraform
- AWS provider (version constraint: ~> 6.0)
- Amazon EC2
- Reusable Terraform modules

## Repository structure

~~~text
.
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
└── modules/
    └── ec2/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
~~~

Each environment directory contains its own provider and module configuration, input variables, outputs, and terraform.tfvars.example file.

## Configuration

1. Install Terraform and configure AWS credentials using a supported AWS CLI profile or environment-based credential method.
2. Select an environment directory.
3. Copy its example variables file and provide a valid AMI ID for the selected AWS Region.

Example for Development:

~~~bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
~~~

Edit terraform.tfvars and replace YOUR_AMI_ID with a valid AMI ID. Review the Region and instance type before applying.

## Plan and deploy

Run these commands from the selected environment directory:

~~~bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
~~~

Repeat from environments/staging or environments/prod to plan and deploy those environments independently.

To remove resources created by the selected environment:

~~~bash
terraform destroy
~~~

## Module inputs

| Input | Purpose |
|---|---|
| ami_id | AMI used by the EC2 instance |
| instance_type | EC2 instance type |
| environment | Environment tag/name |
| project_name | Project tag |

## Outputs

The EC2 module exposes:

- Instance ID
- Public IP
- Private IP
- Public DNS

## Important cost and security notes

- Running EC2 instances can incur AWS charges. Review the plan and AWS pricing before applying.
- The example uses t3.micro, but actual cost and Free Tier eligibility depend on account, Region, and current AWS terms.
- This module currently creates an EC2 instance only. It does not define a VPC, subnet, security group, IAM role, or load balancer.
- Do not commit real credentials or sensitive terraform.tfvars files.
- Review network exposure and security controls before using this configuration for production workloads.

## Future improvements

- Add VPC, subnet, route table, and security group modules.
- Add remote state with locking.
- Add environment-specific instance sizing and tagging conventions.
- Add automated Terraform formatting, validation, and plan checks in CI.

---

**Author:** Yashraj Maddi  
[GitHub](https://github.com/yashraj-1012) · [LinkedIn](https://www.linkedin.com/in/yashraj-maddi00/)
