# CloudWatch Network Monitoring Dashboard

Terraform configuration to create a CloudWatch dashboard for monitoring AWS network resources.

## Resources Monitored

- **VPC**: Traffic metrics (bytes and packets in/out)
- **NAT Gateway**: Data transfer, connections, packets, and errors
- **Internet Gateway**: Network traffic metrics
- **AWS Network Firewall**: Packet inspection, TLS metrics, and stream events
- **VPN**: Tunnel status and data transfer

## Prerequisites

- Terraform >= 1.0
- AWS CLI configured with appropriate credentials
- AWS account with necessary permissions

## Usage

1. Initialize Terraform:
```bash
terraform init
```

2. (Optional) Customize variables:
```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values
```

3. Plan the deployment:
```bash
terraform plan
```

4. Apply the configuration:
```bash
terraform apply
```

5. Access the dashboard URL from the output.

## Variables

- `aws_region`: AWS region (default: eu-west-2)
- `dashboard_name`: Dashboard name (default: network-monitoring-dashboard)

## Outputs

- `dashboard_name`: Name of the created dashboard
- `dashboard_arn`: ARN of the dashboard
- `dashboard_url`: Direct URL to access the dashboard

## Notes

- Metrics will only appear if the corresponding resources exist in your AWS account
- Some metrics require CloudWatch Logs or VPC Flow Logs to be enabled
- Network Firewall metrics require an active AWS Network Firewall deployment
