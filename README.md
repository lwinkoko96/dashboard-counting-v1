# Terraform Infrastructure for Dashboard and Counting Services

This project uses Terraform modules to deploy **dashboard** and **counting** services on AWS EC2.

## Modules Used

- `vpc`
  - subnets
  - NAT Gateway
  - Internet Gateway
- `ec2-instance` for dashboard
- `ec2-instance` for counting
- `security-group` for dashboard
- `security-group` for counting

## Architecture

- **Dashboard instance**
  - Deployed in **public subnet**
  - Publicly accessible
  - Allows inbound:
    - service port from `0.0.0.0/0`
    - SSH port from `0.0.0.0/0`
  - Allows outbound:
    - all traffic to `0.0.0.0/0`

- **Counting instance**
  - Deployed in **private subnet**
  - Not publicly accessible
  - Allows inbound only from dashboard instance:
    - service port
    - SSH port
  - Allows outbound:
    - all traffic to `0.0.0.0/0`

## Network Flow

```text
                Internet
                    |
                    v
           +-------------------+
           | Internet Gateway  |
           +-------------------+
                    |
                    v
           +-------------------+
           |   Public Subnet   |
           +-------------------+
                    |
                    v
          +----------------------+
          |   Dashboard EC2      |
          | - Public access      |
          | - SSH from public    |
          | - Service from public|
          +----------------------+
                    |
                    | Allow only service port + SSH
                    v
           +-------------------+
           |   Private Subnet  |
           +-------------------+
                    |
                    v
          +----------------------+
          |   Counting EC2       |
          | - No public access   |
          | - Access only from   |
          |   Dashboard EC2      |
          +----------------------+
                    |
                    v
             +--------------+
             | NAT Gateway  |
             +--------------+
                    |
                    v
                Internet
```

## Terraform Commands

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
```

## Summary

This setup keeps the **dashboard** public and the **counting** service private, with access allowed only from the dashboard instance.
