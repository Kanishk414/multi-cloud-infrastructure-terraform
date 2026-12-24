# AWS – Terraform Infrastructure Provisioning

This directory contains AWS practical implementations using Terraform. The practicals cover EC2 provisioning, S3 storage, remote state management, and a complete VPC-based NGINX deployment.

## What Is Implemented?

| Practical | What it does |
|---|---|
| EC2 | Provisions an EC2 virtual machine. |
| S3 | Creates an S3 bucket with a unique name and uploads an object. |
| Backend | Configures an S3 remote backend for Terraform state storage and provisions an EC2 instance. |
| Project | Creates a VPC, public and private subnets, Internet Gateway, route table, Security Group, and EC2 instance running NGINX. |

## Prerequisites

- An AWS account.
- Terraform installed.
- AWS CLI installed.
- AWS credentials configured.
- IAM permissions to create the resources used in the practicals.

Verify the installations:

```bash
terraform -version
aws --version
```

## Step 1: Configure AWS Authentication

Configure your AWS credentials:

```bash
aws configure
```

Provide the following when prompted:

- AWS Access Key ID
- AWS Secret Access Key
- Default region name, for example `ap-south-1`
- Default output format, for example `json`

Verify that the CLI is authenticated:

```bash
aws sts get-caller-identity
```

If the command returns your AWS account and identity details, authentication is working.

**Security:** Never upload your AWS access keys or credentials to GitHub.

---

## Practical 1: EC2 Instance Provisioning

**Directory:** `AWS/ec2/`

### What are we building?

A basic EC2 instance using Terraform.

The configuration uses:

- AWS provider.
- AWS region variable.
- Ubuntu AMI ID.
- `t3.small` instance type.
- EC2 instance tag.

### Review before execution

Open the Terraform files and check the following:

| File / Setting | What to check |
|---|---|
| `variable.tf` | Set the AWS region you want to use. |
| `main.tf` | Check the AMI ID and instance type. |
| `providers.tf` | Confirm the provider uses the intended region. |

**Important hardcoded value:** The AMI ID in `main.tf` belongs to a specific AWS region. AMI IDs are regional. If you change the region, find a compatible Ubuntu AMI in that region and replace the existing ID.

### Execute

```bash
cd AWS/ec2

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Enter `yes` when Terraform asks for confirmation.

### Verify

```bash
terraform output
```

The output provides the EC2 public IP address.

You can also verify the instance from the AWS Console under **EC2 → Instances**.

### Cleanup

```bash
terraform destroy
```

---

## Practical 2: S3 Bucket Creation and Object Upload

**Directory:** `AWS/s3/`

### What are we building?

- A uniquely named S3 bucket.
- A random ID to help generate a unique bucket name.
- An S3 object upload using `demo.txt`.

The Terraform configuration uses the `random` provider to generate part of the bucket name.

### Review before execution

Make sure `demo.txt` exists inside the `AWS/s3/` directory.

The object resource uses a relative file path:

```hcl
source = "./demo.txt"
```

Run Terraform from the `AWS/s3/` directory so that the file path resolves correctly.

### Execute

```bash
cd AWS/s3

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Enter `yes` when prompted.

### Verify

Open the AWS Console:

1. Navigate to **S3**.
2. Find the bucket created by Terraform.
3. Open the bucket.
4. Verify that `uploaded.txt` is present.

### Cleanup

```bash
terraform destroy
```

Ensure that the bucket and its contents can be deleted. S3 buckets must be empty before they can be removed.

---

## Practical 3: Terraform Remote State Using S3 Backend

**Directory:** `AWS/backend/`

### What are we building?

This practical demonstrates how Terraform can store its state file remotely in an S3 bucket instead of keeping it only on the local machine.

The backend configuration uses:

- S3 bucket for remote state storage.
- `terraform.tfstate` as the state key.
- `ap-south-1` as the configured region.
- An EC2 instance as the managed resource.

### Important: Create Your Own Backend Bucket

The backend configuration contains a bucket name specific to the original setup.

Before executing Terraform:

1. Open `backend/main.tf`.
2. Find the `backend "s3"` block.
3. Replace the existing bucket name with your own S3 bucket name.
4. Confirm that the bucket already exists in AWS.
5. Confirm that the bucket is in the same region specified in the backend configuration.

**The backend bucket must exist before running `terraform init`.** Terraform does not create this bucket automatically through the backend block.

Example configuration:

```hcl
terraform {
  backend "s3" {
    bucket = "YOUR-UNIQUE-BACKEND-BUCKET"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}
```

Use your own bucket name. S3 bucket names must be globally unique.

### Execute

```bash
cd AWS/backend

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

If Terraform asks to initialize the backend, confirm the initialization.

### Verify

Open the S3 Console:

1. Navigate to your backend bucket.
2. Locate the `terraform.tfstate` object.
3. Confirm that the remote state object has been created.

### Important Notes

- The backend bucket is separate from the EC2 instance being provisioned.
- Do not delete the backend bucket while you still need the Terraform state.
- The current backend configuration does not explicitly enable S3 lockfile-based state locking. Do not assume locking is enabled.
- Protect access to the state file because it can contain sensitive infrastructure information.

### Cleanup

First destroy the resources managed by this Terraform configuration:

```bash
terraform destroy
```

Do not delete the S3 backend bucket until you are certain that you no longer need the remote state.

---

## Practical 4: Complete AWS VPC and NGINX Deployment

**Directory:** `AWS/Project/`

### What are we building?

A complete AWS networking and compute setup using Terraform.

Resources created:

1. VPC – `10.0.0.0/16`
2. Public subnet – `10.0.1.0/24`
3. Private subnet – `10.0.2.0/24`
4. Internet Gateway.
5. Route table with a default route through the Internet Gateway.
6. Public subnet route table association.
7. Security Group allowing HTTP traffic.
8. EC2 instance in the public subnet.
9. NGINX installed through EC2 user data.

The private subnet is created as part of the network setup. The EC2 instance is deployed in the public subnet.

### Review before execution

| File | What it configures |
|---|---|
| `main.tf` | Terraform and provider requirements. |
| `providers.tf` | AWS provider and region. |
| `variables.tf` | Region variable. |
| `vpc.tf` | VPC, subnets, Internet Gateway, and route table. |
| `sg.tf` | Security Group rules. |
| `ec2.tf` | EC2 instance and NGINX installation script. |
| `outputs.tf` | Public IP and HTTP URL. |

**Hardcoded value to update:** The EC2 AMI ID in `ec2.tf` is region-specific. If you use a different region, replace it with a compatible Ubuntu AMI ID available in that region.

The instance type is configured as `t3.micro`. Check availability and account quotas in your selected region.

### Execute

```bash
cd AWS/Project

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Enter `yes` to create the infrastructure.

### Verify NGINX

After deployment, retrieve the URL:

```bash
terraform output
```

Open the output URL in your browser:

```text
http://YOUR-EC2-PUBLIC-IP
```

You should see the NGINX welcome page once the installation has completed.

If the page does not load:

- Confirm the EC2 instance is running.
- Check that the instance has a public IP.
- Confirm the public subnet has a route to the Internet Gateway.
- Check that the Security Group allows inbound TCP port 80.
- Allow a little time for the EC2 user-data script to finish.

### Cleanup

```bash
terraform destroy
```

This removes the resources created by this practical.

---

## Common AWS Issues

| Issue | What to check |
|---|---|
| AWS credentials error | Run `aws configure` and verify with `aws sts get-caller-identity`. |
| Invalid AMI ID | Confirm that the AMI exists in the selected region. |
| S3 bucket name already exists | Choose a globally unique bucket name. |
| Backend initialization error | Confirm that the backend bucket exists and the region is correct. |
| Access denied | Check IAM permissions for the resources being created. |
| NGINX page not loading | Check the public IP, route table, Security Group, and EC2 user-data execution. |
| Resource quota error | Check your AWS service quotas and instance availability. |

## Important Security and Cost Notes

- The HTTP rule in the NGINX practical allows public access on port 80.
- Review inbound rules before deploying in a production environment.
- AWS resources may incur charges depending on resource type and usage.
- Destroy resources after testing.
- Never commit access keys, private keys, Terraform state files, or personal credentials to GitHub.

## Terraform Documentation

- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS EC2 Documentation](https://docs.aws.amazon.com/ec2/)
- [AWS S3 Documentation](https://docs.aws.amazon.com/s3/)
- [Terraform S3 Backend](https://developer.hashicorp.com/terraform/language/backend/s3)

