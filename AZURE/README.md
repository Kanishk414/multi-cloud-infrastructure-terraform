# Microsoft Azure – Terraform Infrastructure Provisioning

This directory contains the Azure implementation of the **Multi-Cloud Infrastructure Provisioning Using Terraform** project.

The practical provisions Azure networking resources and a Linux virtual machine, then automatically installs and starts NGINX using a startup script through VM custom data.

## What Are We Building?

The deployment includes:

1. Azure Resource Group.
2. Virtual Network (VNet).
3. Subnet.
4. Static Public IP.
5. Network Interface (NIC).
6. Network Security Group (NSG).
7. HTTP security rule.
8. Ubuntu Linux Virtual Machine.
9. Automatic NGINX installation using VM custom data.

## Prerequisites

- An active Azure account and subscription.
- Terraform installed.
- Azure CLI installed.
- Permissions to create resource groups, networking resources, public IPs, and virtual machines.

Verify the tools:

```bash
terraform -version
az version
```

## Step 1: Authenticate with Azure

Login using the Azure CLI:

```bash
az login --use-device-code
```

A code will be displayed. Open the provided Microsoft device login page, enter the code, and complete authentication.

Check your active subscription:

```bash
az account show
```

List available subscriptions:

```bash
az account list --output table
```

If you have multiple subscriptions, select the one you want to use:

```bash
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

Verify the selected subscription:

```bash
az account show
```

## Step 2: Configure Your Own Values

Before running Terraform, review the following configuration files.

| File | What to check or update |
|---|---|
| `main.tf` | AzureRM provider version requirement. |
| `providers.tf` | Azure provider configuration. |
| `variables.tf` | Required region variable. |
| `terraform.tfvars` | Set your Azure deployment region. |
| `virtualnetwork.tf` | Review Resource Group, VNet, subnet, NIC, and public IP configuration. |
| `security.tf` | Review NSG inbound rules. |
| `virtualmachine.tf` | Review VM size, administrator username, and Ubuntu image. |
| `output.tf` | Defines the HTTP URL output. |

### Configure the Azure Region

Open `terraform.tfvars` and set a region supported by your subscription.

Example:

```hcl
region = "Central India"
```

You can view available Azure locations using:

```bash
az account list-locations --output table
```

Use a location name supported by your subscription.

## Step 3: Understand the Network Security Rules

The NSG allows inbound TCP port **80** for HTTP access to the NGINX web server.

SSH access is not required for this practical because NGINX is installed automatically through the VM startup script. If you want SSH access for troubleshooting, you can add an SSH inbound rule on TCP port 22 and configure your own SSH key.

## Step 4: Deploy Azure Infrastructure

Open a terminal in the Azure directory:

```bash
cd AZURE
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

Review the deployment plan:

```bash
terraform plan
```

Create the resources:

```bash
terraform apply
```

Enter `yes` when prompted.

## Step 5: Verify the NGINX Deployment

The VM custom data script automatically installs and starts NGINX during VM provisioning.

After Terraform completes:

```bash
terraform output
```

Copy the HTTP URL from the output and open it in your browser:

```text
http://YOUR-AZURE-VM-PUBLIC-IP
```

You should see the **NGINX welcome page** once the startup script has completed.

No SSH connection is required to verify this deployment.

## Step 6: Destroy the Infrastructure

When you finish testing, remove the resources:

```bash
terraform destroy
```

Enter `yes` to confirm.

This helps prevent unnecessary Azure charges.

## Common Azure Issues

| Issue | Solution |
|---|---|
| Azure login error | Run `az login --use-device-code` again. |
| Wrong subscription selected | Use `az account list --output table` and `az account set --subscription`. |
| VM size unavailable | Choose a VM size supported in your selected region and subscription. |
| Quota exceeded | Check your Azure subscription's regional compute quota. |
| NGINX page not loading | Check the VM public IP, NSG HTTP rule, and allow time for the startup script to finish. |
| Startup script issue | If SSH access is configured, inspect `sudo journalctl -u cloud-final.service` on the VM. |

## Important Security and Cost Notes

- HTTP is publicly accessible through port 80 for browser verification.
- SSH is not required by the current deployment. Add an SSH rule only if you need remote troubleshooting.
- Azure resources may incur charges.
- Destroy the resources after testing.
- Do not upload private keys, credentials, state files, or personal variable files to GitHub.

## Terraform Documentation

- [AzureRM Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Virtual Machines](https://learn.microsoft.com/azure/virtual-machines/)
- [Azure Virtual Network](https://learn.microsoft.com/azure/virtual-network/)
- [Azure Network Security Groups](https://learn.microsoft.com/azure/virtual-network/network-security-groups-overview)