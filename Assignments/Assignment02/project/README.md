# Cloud Computing Assignment 02
## Automated Nginx Reverse Proxy and Apache Backend Deployment

### 1. Project Overview

This project uses Terraform to deploy an AWS infrastructure containing an Nginx reverse proxy and three Apache backend servers. Nginx distributes incoming requests between two primary backends, while the third backend acts as a backup.

The implementation includes HTTPS, custom error pages, rate limiting, and backend health monitoring.

### 2. Architecture Overview

```text
                 Internet
                    |
             Internet Gateway
                    |
          VPC Default Route Table
                    |
              Public Subnet
                    |
               Nginx Proxy
              /      |      \
             /       |       \
          Web-1    Web-2    Web-3
         Primary  Primary   Backup
```

All four EC2 instances are deployed in one public subnet within a single Availability Zone.

### 3. Prerequisites

- Terraform
- AWS CLI and authorized lab account access
- AWS Singapore region (ap-southeast-1)
- SSH key pair
- Amazon Linux 2023 AMI
- GitHub Codespaces or a local terminal

### 4. Project Structure

```text
project/
├── main.tf
├── locals.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── README.md
├── modules/
│   ├── networking/
│   ├── security/
│   └── webserver/
└── scripts/
    ├── apache-setup.sh
    ├── nginx-setup.sh
    └── health-check.sh
```

### 5. Networking Implementation

The VPC is created in the root main.tf file with DNS support and DNS hostnames enabled.

The VPC ID and default route table ID are passed to the networking module using:

- aws_vpc.myapp_vpc.id
- aws_vpc.myapp_vpc.default_route_table_id

The networking module creates a public subnet and attaches an Internet Gateway to the VPC. It configures the VPC's default route table with a 0.0.0.0/0 route through the Internet Gateway.

The subnet uses the VPC's default route table and automatically assigns public IPv4 addresses to instances.

### 6. Terraform Modules

#### Networking Module

Inputs:
- vpc_id
- default_route_table_id
- subnet_cidr_block
- availability_zone
- env_prefix

Outputs:
- vpc_id
- subnet_id
- igw_id
- route_table_id

#### Security Module

Inputs:
- vpc_id
- env_prefix
- my_ip

Outputs:
- nginx_sg_id
- backend_sg_id

#### Webserver Module

Inputs:
- env_prefix
- instance_name
- instance_type
- ami_id
- availability_zone
- subnet_id
- security_group_id
- public_key
- script_path
- instance_suffix
- common_tags

Outputs:
- instance_id
- public_ip
- private_ip

The reusable webserver module deploys the Nginx proxy and three Apache backends. The backend module uses for_each to create web-1, web-2 and web-3.

### 7. Security Group Rules

The Nginx security group allows public HTTP and HTTPS traffic. SSH access is limited to the deployment user's public IPv4 address.

The backend security group allows HTTP traffic from the Nginx security group and SSH access from the deployment user's public IPv4 address.

Both groups allow outbound traffic.

### 8. Backend Configuration

- Web-1: Primary Apache backend
- Web-2: Primary Apache backend
- Web-3: Backup Apache backend

The Nginx proxy forwards requests to the primary servers using their private IP addresses. Web-3 is configured as the backup server.

The Apache setup script installs and configures the backend web service. The Nginx setup script prepares the proxy configuration.

### 9. Deployment Instructions

1. Open the project directory.
2. Verify AWS lab access and the Singapore region.
3. Prepare terraform.tfvars using terraform.tfvars.example.
4. Provide the correct AMI ID, Availability Zone, CIDR blocks and SSH public key path.
5. Initialize and validate Terraform.

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

6. Retrieve the proxy and backend addresses from Terraform outputs.
7. Complete the Nginx upstream configuration using the backend private IPs.
8. Verify the proxy and backend responses.

### 10. Testing

The following tests were performed:

- HTTPS access through the Nginx proxy.
- Response distribution between primary backends.
- Backup server response when primary backends were unavailable.
- Custom 404 and 502 error pages.
- Rate limiting using concurrent requests.
- Backend health monitoring and failure recovery.

The backup test demonstrated that web-3 could serve requests when the primary backends were unavailable. It does not provide redundancy for the Nginx proxy itself.

### 11. Health Monitoring and Logs

The health-check.sh script checks the HTTP response of each backend using its private IP address.

It records HEALTHY or FAILED - ALERT status with a timestamp and repeats the checks after 30 seconds.

The script is located in:

scripts/health-check.sh

The monitoring log is stored on the Nginx instance at:

~/backend-health.log

The failure test confirmed that web-1 generated an alert when Apache stopped and returned to HEALTHY after Apache restarted.

Nginx logs:
- /var/log/nginx/access.log
- /var/log/nginx/error.log

Apache logs:
- /var/log/httpd/access_log
- /var/log/httpd/error_log

### 12. Troubleshooting

- If the AMI is unavailable, verify that the AMI ID belongs to the Singapore region.
- If a backend is unavailable, check the Apache service status and health log.
- If Nginx returns 502, verify that the configured backend addresses are correct and the backend services are running.
- If the proxy returns 429 during the rate-limit test, the configured request limit has been reached.
- If SSH access fails, verify the assigned key pair and authorized connection details.

### 13. Architecture Limitation

The backup backend provides service continuity when the primary backends fail. However, the project uses only one Nginx proxy in one Availability Zone.

If the proxy or the Availability Zone becomes unavailable, users may lose access even when a backup backend exists. Therefore, this implementation does not provide full high availability.

### 14. Resource Cleanup

After completing the tests and collecting the required screenshots, remove the lab resources using:

```bash
terraform destroy
```

Verify that the resources have been removed from the AWS lab account.
