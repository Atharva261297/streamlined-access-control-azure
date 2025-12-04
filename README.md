# Streamlined Access Control for Azure

> **Note:** This is a tutorial repository intended for educational purposes only.

This repository provides a streamlined approach to managing access control in Microsoft Azure using Terraform. It is designed to help automate and organize role assignments, policies, and resource access for users and groups in an Azure environment.

## Project Structure

```
azure/
  assignments_groups.tf      # Role assignments for groups
  assignments_users.tf       # Role assignments for users
  data.tf                    # Data sources for Azure resources
  local.tf                   # Local variables and helpers
  provider.tf                # Azure provider configuration
  role_policies.tf           # Custom role policies
  roles.tf                   # Role definitions
  variables.tf               # Input variables
```

## Prerequisites
- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- Azure subscription and credentials
- (Optional) IntelliJ IDEA or other IDE for development

## Setup Instructions
1. Clone this repository:
   ```sh
   git clone https://github.com/your-username/streamlined-access-control-azure.git
   cd streamlined-access-control-azure
   ```
2. Initialize Terraform:
   ```sh
   cd azure
   terraform init
   ```
3. Create a `terraform.tfvars` file to provide values for the variables defined in `variables.tf`.
4. Review and update variables in `variables.tf` as needed.
5. Plan and apply the configuration:
   ```sh
   terraform plan
   terraform apply
   ```

## Usage
- Define users, groups, and roles in the respective Terraform files.
- Use `terraform apply` to provision and update access control settings in Azure.
- Customize role policies and assignments as required for your organization.

## GitHub Actions Workflows

This repository includes automated workflows for managing and validating Terraform changes:

- **Update Access control**: Runs automatically on every push to the `main` branch. This workflow applies the Terraform configuration from the `azure/` directory to your Azure environment, ensuring that access control changes are deployed consistently.

- **Validate Terraform**: Runs whenever a pull request is created or updated targeting the `main` branch. This workflow validates the Terraform scripts, runs a plan, and posts the plan output as a comment on the pull request. This helps reviewers understand the impact of proposed changes before merging.

## Contact
For questions or support, please contact the repository maintainer.
