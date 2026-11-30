# Azure Linux web server with Terraform

Infrastructure as code for a small Linux web server on Azure: resource group, virtual network, subnet, network security group, public IP, network interface, and an Ubuntu 24.04 VM that installs nginx on first boot using cloud-init.

## Status

- Written and checked locally with `terraform fmt` and `terraform validate`. The same two checks run automatically in GitHub Actions on every push (see `.github/workflows/terraform-checks.yml`); they need no Azure login.
- **Not deployed.** No `terraform plan` or `terraform apply` has been run against a real Azure subscription, so the code is untested against Azure. VM size and region availability have not been verified.

## What it creates (8 resources)

| Resource | Purpose |
|---|---|
| Resource group | Container for everything, so it can be deleted in one step |
| Virtual network and subnet | Private network (10.10.0.0/16) and one subnet (10.10.1.0/24) |
| Network security group | Allows HTTP (80) from anywhere and SSH (22) only from one admin address; attached to the subnet |
| Public IP | Static Standard address for the web server |
| Network interface | Connects the VM to the subnet and the public IP |
| Linux VM | Ubuntu 24.04, SSH-key login only, password login disabled |

cloud-init (`cloud-init.yaml`) installs nginx and publishes a simple page when the VM first starts.

## Security choices

- SSH is limited to a single address passed in as a variable; it is never open to the whole internet.
- Password authentication is disabled. Only an SSH key can log in.
- No secrets are stored in this repository: state files, `terraform.tfvars` and private keys are excluded by `.gitignore`.

## How to deploy (when you have an Azure subscription)

1. Install Terraform and the Azure CLI, then run `az login`.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and set `ssh_allowed_cidr` to your own address, for example `203.0.113.10/32`.
3. Create an SSH key pair and make sure the path in `ssh_public_key_path` points to the public key.
4. Run `terraform init`, then `terraform plan`, and review the plan.
5. Run `terraform apply` only after checking the cost of the VM and public IP.
6. Open the address shown in the `web_public_ip` output in a browser.
7. Clean up: `terraform destroy`.

## Cost note

The VM and the Standard public IP cost money while they exist. Destroy the resources when finished.

## What I learned

- How Terraform providers, resources, variables, outputs and dependencies fit together.
- How an NSG, subnet, NIC and public IP combine to expose a server safely.
- How to keep secrets and state files out of version control.

## Limitations and next steps

- Deploy to a real subscription and record the result.
- Add a remote state backend and a CI check that runs `terraform fmt` and `terraform validate`.
