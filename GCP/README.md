# Google Cloud Platform – Terraform Infrastructure Provisioning

This directory contains the GCP implementation of the **Multi-Cloud Infrastructure Provisioning Using Terraform** project.

The practical provisions a custom VPC network, subnet, firewall rules, and a Compute Engine virtual machine. NGINX is automatically installed and started using a VM metadata startup script.

## What Are We Building?

The deployment includes:

1. Google Cloud Compute Engine API activation.
2. Custom VPC network.
3. Subnetwork.
4. Firewall rule for HTTP.
5. Compute Engine virtual machine.
6. Ubuntu 22.04 boot disk.
7. External public IP address.
8. Automatic NGINX installation using a metadata startup script.

## Prerequisites

- An active Google Cloud account.
- A Google Cloud project.
- Billing enabled for the project.
- Terraform installed.
- Google Cloud CLI installed.
- Required IAM permissions to enable APIs and create Compute Engine and networking resources.

Verify the tools:

```bash
terraform -version
gcloud version
```

## Step 1: Authenticate with Google Cloud

Login to your Google Cloud account:

```bash
gcloud auth login
```

Configure Application Default Credentials (ADC), which Terraform's Google provider can use:

```bash
gcloud auth application-default login
```

**Important:** `gcloud auth login` and `gcloud auth application-default login` serve different purposes. Run both commands for this setup.

## Step 2: Select Your GCP Project

List available projects:

```bash
gcloud projects list
```

Set your project:

```bash
gcloud config set project YOUR_GCP_PROJECT_ID
```

Verify the active project:

```bash
gcloud config get-value project
```

Replace `YOUR_GCP_PROJECT_ID` with your actual Google Cloud project ID.

## Step 3: Enable the Required API

This project uses the Compute Engine API.

Enable it through the CLI:

```bash
gcloud services enable compute.googleapis.com
```

The Terraform configuration also includes an API service resource in `api.tf`.

The account must have permission to enable services in the selected project. Billing must also be enabled where required.

## Step 4: Configure Your Own Values

Before executing Terraform, open `terraform.tfvars`.

The file contains project-specific configuration. Use your own values.

Example:

```hcl
project_id = "YOUR_GCP_PROJECT_ID"
region     = "asia-south1"
zone       = "asia-south1-a"
```

Replace the example project ID with your actual project ID.

Choose a region and zone supported by your project. The zone must belong to the selected region.

You can view available zones using:

```bash
gcloud compute zones list
```

### Review the Other Configuration Files

| File | What it configures |
|---|---|
| `versions.tf` | Google provider version requirement. |
| `providers.tf` | GCP project, region, and zone. |
| `variables.tf` | Project ID, region, and zone variables. |
| `terraform.tfvars` | Your project-specific values. |
| `api.tf` | Enables the Compute Engine API. |
| `network.tf` | Custom VPC and subnet. |
| `firewall.tf` | HTTP firewall rule. |
| `compute.tf` | VM, boot disk, external IP, and NGINX startup script. |
| `output.tf` | Project ID, VM name, external IP, and URL. |

### Check the VM Configuration

The current VM configuration uses:

- Machine type: `n2-standard-2`
- Ubuntu image: `ubuntu-os-cloud/ubuntu-2204-lts`
- Boot disk: 10 GB, `pd-standard`
- Network tag: `nginx-server`

Check that the selected machine type is available in your chosen zone and that your project has sufficient quota. The machine type may incur charges.

If you choose a different machine type, update the existing `machine_type` value in `compute.tf`.

## Step 5: Understand the Firewall Rule

The firewall allows inbound TCP port **80** for HTTP access to the NGINX web server.

SSH access is not required for this practical because NGINX is installed automatically through the VM metadata startup script. If you want SSH access for troubleshooting, you can manually add a firewall rule for TCP port 22 and configure the required access.

## Step 6: Deploy the Infrastructure

Open a terminal in the GCP directory:

```bash
cd GCP
```

Initialize Terraform:

```bash
terraform init
```

Format the configuration:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

Review the plan:

```bash
terraform plan
```

Deploy the infrastructure:

```bash
terraform apply
```

Enter `yes` when prompted.

## Step 7: Verify the NGINX Deployment

The VM metadata startup script automatically installs and starts NGINX during VM provisioning.

After Terraform completes:

```bash
terraform output
```

Copy the HTTP URL from the output and open it in your browser:

```text
http://YOUR-GCP-VM-EXTERNAL-IP
```

You should see the **NGINX welcome page** once the startup script has completed.

No SSH connection is required to verify this deployment.

## Step 8: Destroy the Infrastructure

After testing, remove the resources:

```bash
terraform destroy
```

Enter `yes` to confirm.

## Common GCP Issues

| Issue | Solution |
|---|---|
| Application Default Credentials error | Run `gcloud auth application-default login`. |
| Wrong project selected | Run `gcloud config set project YOUR_GCP_PROJECT_ID`. |
| Compute Engine API disabled | Run `gcloud services enable compute.googleapis.com`. |
| Permission denied while enabling APIs | Check IAM permissions for service usage and project administration. |
| Billing not enabled | Enable billing for the selected project. |
| Invalid zone or machine type | Choose a supported zone and machine type. |
| VM quota exceeded | Check Compute Engine quotas for your project and region. |
| NGINX page not loading | Check the external IP, HTTP firewall rule, network tag, and allow time for the startup script to finish. |
| Startup script failure | If SSH access is configured, inspect `sudo journalctl -u google-startup-scripts.service` on the VM. |

### Note About Shell Script Line Endings

If you later move the startup commands into an external `.sh` file and run into errors related to Windows line endings, check whether the file uses CRLF.

For Linux shell scripts, use LF line endings. In Visual Studio Code, the line-ending selector is available in the bottom status bar. Select `LF` before saving.

The current Terraform practical uses an inline metadata startup script, so this note applies if you choose to use a separate script file.

## Important Security and Cost Notes

- HTTP is publicly accessible through port 80 for browser verification.
- SSH is not required by the current deployment. Add an SSH firewall rule only if you need remote troubleshooting.
- Compute Engine resources may incur charges.
- Destroy resources after testing.
- Do not commit credentials, service account keys, Terraform state files, or personal `.tfvars` files to GitHub.

## Terraform Documentation

- [Google Provider Documentation](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Google Compute Engine](https://cloud.google.com/compute/docs)
- [VPC Networks](https://cloud.google.com/vpc/docs)
- [Firewall Rules](https://cloud.google.com/firewall/docs)