# Terraform Practice

This repository is designed to help you get started with Terraform and practice setting up infrastructure as code (IaC) on AWS.

## What is Terraform?

Terraform is an open-source infrastructure as code software tool created by HashiCorp. It allows you to define and provision infrastructure using a high-level configuration language. Terraform can manage both existing and popular service providers as well as custom in-house solutions.

---

## Prerequisites

1. **Install Terraform**:
   - Download Terraform from the [official website](https://www.terraform.io/downloads).
   - Follow the installation guide for your operating system.

2. **AWS CLI**:
   - Install the AWS Command Line Interface (CLI) by following the [installation guide](https://aws.amazon.com/cli/).
   - Configure your AWS CLI with your AWS credentials:
     ```bash
     aws configure
     ```
     Provide your `AWS Access Key ID`, `AWS Secret Access Key`, `Default region name`, and `Default output format`.

3. **AWS Account**:
   - Ensure you have an active AWS account with permissions to create and manage resources.

---

## Getting Started with Terraform

### Step 1: Terraform Configuration File

Terraform configurations are written in `.tf` files. Below is an example `main.tf` file to create an AWS S3 bucket.

```hcl
provider "aws" {
  region = "us-west-2"
}

resource "aws_s3_bucket" "example_bucket" {
  bucket = "my-example-bucket"
  acl    = "private"

  tags = {
    Name        = "ExampleBucket"
    Environment = "Dev"
  }
}
```

### Step 2: Initialize Terraform

Run the following command to initialize the directory and download the required provider plugins:

```bash
terraform init
```

### Step 3: Plan the Infrastructure

Generate and review an execution plan to see what Terraform will do:

```bash
terraform plan
```

### Step 4: Apply the Configuration

Apply the changes required to reach the desired state of the configuration:

```bash
terraform apply
```

### Step 5: Destroy the Infrastructure

To clean up and remove all resources defined in the configuration:

```bash
terraform destroy
```

---

## Common Terraform Commands

| Command                | Description                                                                 |
|------------------------|-----------------------------------------------------------------------------|
| `terraform init`       | Initialize a Terraform working directory.                                  |
| `terraform plan`       | Show changes required by the current configuration.                        |
| `terraform apply`      | Apply the changes required to reach the desired state.                     |
| `terraform destroy`    | Destroy the Terraform-managed infrastructure.                              |
| `terraform fmt`        | Format Terraform configuration files to a canonical format.                |
| `terraform validate`   | Check whether the configuration is syntactically valid.                    |
| `terraform output`     | Read an output variable from a state file.                                 |
| `terraform state`      | Manage Terraform state files.                                              |
| `terraform show`       | Provide human-readable output from a state or plan file.                   |

---

## Configuring Terraform with an AWS Account

To use Terraform with AWS, you need to configure the AWS provider. Below is an example provider configuration:

```hcl
provider "aws" {
  region     = "us-west-2"
  access_key = "your-access-key-id"
  secret_key = "your-secret-access-key"
}
```

> **Note**: It's recommended to use environment variables or an AWS credentials file instead of hardcoding access keys.

### Using Environment Variables

Set the following environment variables for AWS credentials:

```bash
export AWS_ACCESS_KEY_ID="your-access-key-id"
export AWS_SECRET_ACCESS_KEY="your-secret-access-key"
export AWS_DEFAULT_REGION="us-west-2"
```

### Using AWS IAM Roles

If you are running Terraform on an EC2 instance, you can assign an IAM role to the instance. Terraform will automatically use the instance's IAM role credentials.

---

## Best Practices for Terraform with AWS

1. **Avoid hardcoding credentials**: Use environment variables or AWS IAM roles.
2. **Use remote state storage**: Store the Terraform state file in a secure backend like AWS S3 with state locking enabled.
3. **Modular configurations**: Break down configurations into reusable modules.
4. **Version control**: Keep your Terraform configurations in a Git repository.
5. **Plan before apply**: Always run `terraform plan` before applying changes.

---

## Resources

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS CLI Documentation](https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-welcome.html)

---

## License

This repository is licensed under the MIT License. See `LICENSE` for details.