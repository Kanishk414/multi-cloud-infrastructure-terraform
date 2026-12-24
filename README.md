# Multi-Cloud Infrastructure Provisioning Using Terraform

A hands-on **Infrastructure as Code (IaC) project** that demonstrates how to provision, configure, and manage infrastructure across **Amazon Web Services (AWS), Microsoft Azure, and Google Cloud Platform (GCP)** using Terraform.

This project showcases practical cloud engineering skills through virtual machine provisioning, cloud networking, security configuration, storage management, remote state management, and NGINX web server deployment.

## Project Objective

The goal of this project is to demonstrate how Terraform can be used to provision infrastructure across different cloud providers using declarative configuration files.

Instead of manually creating resources through cloud consoles, Terraform is used to define infrastructure as code, review planned changes, deploy resources, and manage their lifecycle.

## What Have I Implemented?

| Cloud | Implementations |
|---|---|
| **AWS** | EC2 provisioning, S3 bucket creation, object upload, S3 remote backend, VPC, public and private subnets, Internet Gateway, route table, Security Group, NGINX deployment |
| **Microsoft Azure** | Resource Group, Virtual Network, Subnet, Public IP, Network Interface, Network Security Group, Linux Virtual Machine, NGINX deployment |
| **GCP** | Compute Engine API activation, custom VPC, Subnet, Firewall Rules, Compute Engine VM, startup script, NGINX deployment |

Each cloud implementation is independent. You can execute AWS, Azure, or GCP separately without deploying all three.

## Architecture Overview

The main deployment objective is to provision a Linux virtual machine in each cloud platform and deploy an NGINX web server.

```text
                 TERRAFORM (IaC)
                       |
          +------------+------------+
          |            |            |
         AWS          AZURE         GCP
          |            |            |
         VPC          VNet          VPC
          |            |            |
        Subnet        Subnet       Subnet
          |            |            |
      Security       NSG Rules   Firewall Rules
       Group           |            |
          |            |            |
         EC2         Linux VM   Compute Engine
          |            |            |
        NGINX        NGINX         NGINX
          |            |            |
       HTTP :80     HTTP :80      HTTP :80
```

## Repository Structure

The repository is organized by cloud provider. AWS also contains separate directories for its individual practicals.

```text
TERRAFORM/
│
├── AWS/
│   ├── backend/
│   ├── ec2/
│   ├── Project/
│   ├── s3/
│   └── README.md
│
├── AZURE/
│   ├── main.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── virtualnetwork.tf
│   ├── virtualmachine.tf
│   ├── security.tf
│   ├── output.tf
│   └── README.md
│
├── GCP/
│   ├── api.tf
│   ├── compute.tf
│   ├── firewall.tf
│   ├── network.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── versions.tf
│   ├── output.tf
│   └── README.md
│
├── .gitignore
└── README.md
```

*The tree above highlights the main project files. Keep the actual filenames and folder names in your repository as they are.*

## Prerequisites

Install the following tools before executing the practicals:

- Terraform
- Git
- Visual Studio Code (recommended)
- AWS CLI
- Azure CLI
- Google Cloud CLI

Official installation documentation:

- [Terraform Installation](https://developer.hashicorp.com/terraform/install)
- [AWS CLI Installation](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
- [Azure CLI Installation](https://learn.microsoft.com/cli/azure/install-azure-cli)
- [Google Cloud CLI Installation](https://cloud.google.com/sdk/docs/install)

Verify Terraform installation:

```bash
terraform -version
```

## Configure Your Own Environment Before Deployment

**Important:** The Terraform files contain some configuration values that are specific to the original development environment. Before running the project, review the cloud-specific README and replace those values with your own.

Examples of values you may need to update:

| Configuration | What you should do |
|---|---|
| AWS region | Use the AWS region in which you want to deploy resources. |
| AWS AMI ID | Confirm that the configured AMI exists in your selected region. |
| AWS backend bucket | Create your own S3 bucket and update the backend configuration. |
| Azure region | Set a region available in your Azure subscription. |
| Azure SSH public-key path | Replace the original computer's public-key path with your own. |
| GCP project ID | Use your own Google Cloud project ID. |
| GCP region and zone | Select a region and zone available to your project. |

Do not copy cloud credentials, private keys, personal Terraform state files, or machine-specific configuration into a public repository.

## Cloud-wise Execution Guides

### 1. AWS – Amazon Web Services

AWS contains four practical implementations:

1. EC2 instance provisioning.
2. S3 bucket creation and file upload.
3. Remote Terraform state management using an S3 backend.
4. Complete VPC and EC2 NGINX deployment.

**Detailed instructions:** [AWS README](AWS/README.md)

### 2. Microsoft Azure

Provision Azure networking infrastructure and a Linux virtual machine with NGINX using Terraform.

**Detailed instructions:** [Azure README](AZURE/README.md)

### 3. Google Cloud Platform

Provision a custom VPC, subnet, firewall rules, and a Compute Engine virtual machine with NGINX using Terraform.

**Detailed instructions:** [GCP README](GCP/README.md)

## Standard Terraform Workflow

Run Terraform commands from the directory containing the relevant `.tf` files.

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

To remove resources created by a practical:

```bash
terraform destroy
```

Review the execution plan before applying changes. Terraform commands should be executed separately for each practical directory.

## Important Deployment Notes

- Authenticate with the appropriate cloud CLI before running Terraform.
- Ensure that your cloud account has the required permissions and billing is enabled where applicable.
- Update hardcoded, machine-specific, and account-specific values before deployment.
- Enable the required cloud APIs or services.
- Check resource availability, quotas, and regional support.
- Public IP addresses and cloud resources may incur charges.
- Destroy resources when you have finished testing.
- Do not upload credentials, private keys, `.tfstate` files, or personal `.tfvars` files to GitHub.
- Review firewall and security group rules before exposing resources publicly.

## Author

**Kanishk Pardikar**

GitHub: [Kanishk414](https://github.com/Kanishk414)

