terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
variable "aws_region" {
  description = "AWS region supplied by your sandbox"
  type        = string
  default     = "us-east-1"
}
provider "aws" {
  region = var.aws_region
}
# TODO: Add VPC, subnet, route tables, security groups and compute in a later lab.
