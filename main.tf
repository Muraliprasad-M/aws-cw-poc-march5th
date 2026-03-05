terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_cloudwatch_dashboard" "network_monitoring" {
  dashboard_name = var.dashboard_name

  dashboard_body = jsonencode({
    widgets = [
      # VPC Flow Logs Metrics
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/VPC", "BytesIn", { stat = "Sum", label = "Bytes In" }],
            [".", "BytesOut", { stat = "Sum", label = "Bytes Out" }],
            [".", "PacketsIn", { stat = "Sum", label = "Packets In" }],
            [".", "PacketsOut", { stat = "Sum", label = "Packets Out" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "VPC Traffic Metrics"
          yAxis = {
            left = {
              label = "Count"
            }
          }
        }
      },
      # NAT Gateway Metrics
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/NATGateway", "BytesInFromSource", { stat = "Sum" }],
            [".", "BytesInFromDestination", { stat = "Sum" }],
            [".", "BytesOutToSource", { stat = "Sum" }],
            [".", "BytesOutToDestination", { stat = "Sum" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "NAT Gateway - Data Transfer"
        }
      },
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/NATGateway", "ActiveConnectionCount", { stat = "Sum" }],
            [".", "ConnectionAttemptCount", { stat = "Sum" }],
            [".", "ConnectionEstablishedCount", { stat = "Sum" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "NAT Gateway - Connections"
        }
      },
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/NATGateway", "PacketsInFromSource", { stat = "Sum" }],
            [".", "PacketsInFromDestination", { stat = "Sum" }],
            [".", "PacketsOutToSource", { stat = "Sum" }],
            [".", "PacketsOutToDestination", { stat = "Sum" }],
            [".", "PacketsDropCount", { stat = "Sum", color = "#d62728" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "NAT Gateway - Packets"
        }
      },
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/NATGateway", "ErrorPortAllocation", { stat = "Sum", color = "#d62728" }],
            [".", "IdleTimeoutCount", { stat = "Sum" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "NAT Gateway - Errors"
        }
      },
      # Internet Gateway Metrics
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/EC2", "NetworkIn", { stat = "Sum", label = "Network In (IGW)" }],
            [".", "NetworkOut", { stat = "Sum", label = "Network Out (IGW)" }],
            [".", "NetworkPacketsIn", { stat = "Sum" }],
            [".", "NetworkPacketsOut", { stat = "Sum" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "Internet Gateway Traffic"
        }
      },
      # AWS Network Firewall Metrics
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/NetworkFirewall", "Packets", { stat = "Sum" }],
            [".", "DroppedPackets", { stat = "Sum", color = "#d62728" }],
            [".", "PassedPackets", { stat = "Sum", color = "#2ca02c" }],
            [".", "RejectedPackets", { stat = "Sum", color = "#ff7f0e" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "Network Firewall - Packets"
        }
      },
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/NetworkFirewall", "StreamEventCount", { stat = "Sum" }],
            [".", "TLSErrors", { stat = "Sum", color = "#d62728" }],
            [".", "TLSPassedPackets", { stat = "Sum" }],
            [".", "TLSRejectedPackets", { stat = "Sum", color = "#ff7f0e" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "Network Firewall - TLS & Streams"
        }
      },
      # VPN Metrics
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/VPN", "TunnelState", { stat = "Average" }],
            [".", "TunnelDataIn", { stat = "Sum" }],
            [".", "TunnelDataOut", { stat = "Sum" }]
          ]
          period = 300
          stat   = "Average"
          region = var.aws_region
          title  = "VPN - Tunnel Status & Data Transfer"
          yAxis = {
            left = {
              min = 0
              max = 1
            }
          }
        }
      },
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/VPN", "TunnelDataIn", { stat = "Sum", label = "Data In" }],
            [".", "TunnelDataOut", { stat = "Sum", label = "Data Out" }]
          ]
          period = 300
          stat   = "Sum"
          region = var.aws_region
          title  = "VPN - Data Transfer"
        }
      }
    ]
  })
}
