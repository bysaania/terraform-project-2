# ============================================================
# PROJECT B — Terraform on AWS
# main.tf — The main infrastructure configuration
#
# What this file does:
#   1. Connects to AWS (provider block)
#   2. Creates an SSH key pair so you can log into the server
#   3. Creates a security group (firewall rules)
#   4. Spins up one EC2 instance (your Linux server)
#
# Run order:
#   terraform init     → download AWS plugin
#   terraform fmt      → formating of the .tf files
#   terraform validate → validate for any errors or typos
#   terraform plan     → preview what will be created
#   terraform apply    → actually create it
#   terraform destroy  → delete everything
#
# NOTE — Alternate Security Group style available:
#   This file defines the security group using the classic style —
#   ingress/egress rules nested INSIDE one aws_security_group block.
#   A modern alternative (separate rule resources, the current
#   HashiCorp-recommended pattern) is provided for reference at:
#     alternate/main-modern-sg-style.tf.example
#   It is NOT loaded by Terraform (the .tf.example extension is
#   intentional) and will not run unless you manually copy it in.
#   See README.md → "Alternate Security Group Pattern" for details.
# ============================================================


# ---- 1. Required Providers --------------------------------------
# Tells Terraform exactly WHERE to get the AWS provider from
# (the official HashiCorp one, not some other "aws" provider)
# and WHICH version is acceptable.
#
# "~> 6.0" means "any 6.x version, but not 7.0 or higher"
# This is called version pinning — it prevents your project from
# silently picking up a newer provider version that might break things.

# Here is the documentation link : https://registry.terraform.io/providers/hashicorp/aws/latest/docs
# When I built this project, the latest version was v6.51.0, could be different in the future 


terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}


# ---- 2. Provider Configuration -----------------------------------
# Tells Terraform: "We are working with AWS, in this region"
# The region comes from variables.tf (default: us-east-1)

provider "aws" {
  region = var.aws_region
}


# ---- 3. SSH Key Pair -------------------------------------------
# Uploads your PUBLIC key (~/.ssh/id_rsa.pub) to AWS
# AWS stores it and puts it on the EC2 instance at launch
# You then use your PRIVATE key (~/.ssh/id_rsa) to SSH in

resource "aws_key_pair" "terraform_key" {
  key_name   = "terraform-project-2-key"
  public_key = file(var.public_key_path)


  tags = {
    Name    = "terraform-project-2-key"
    Project = "terraform-project-2"
  }
}




# ---- 4. Security Group -----------------------------------------
# A security group is AWS's firewall
# "ingress" = traffic coming IN to the server
# "egress"  = traffic going OUT from the server
#
# We allow:
#   - Port 22  (SSH)  so you can log in from your terminal
#   - Port 80  (HTTP) so a browser can reach the server
#   - All outbound traffic (so the server can reach the internet)



resource "aws_security_group" "terraform_sg" {
  description = "Allow SSH and HTTP inbound, all outbound"
  name        = "terraform-project-2-sg"

  # Allow SSH from anywhere (port 22)

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # This means from any IP
  }


  # Allow HTTP from anywhere (port 80)

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  # Allow all outbound traffic

  egress {
    description = "Allow all outbound traffic"
    to_port     = 0
    from_port   = 0
    protocol    = "-1" # -1 means "any protocol"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "terraform-project-2-sg"
    Project = "terraform-project-2"
  }

}


# ---- 5. EC2 Instance -------------------------------------------
# This is the actual Linux server
#
# ami           = The OS image (like an ISO). We use Ubuntu 26.04.
# instance_type = The hardware size. t3.micro free tier eligible.
# key_name      = Links to the key pair we created above.
# vpc_security_group_ids = Links to the security group we created above.




resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.terraform_key.key_name
  vpc_security_group_ids = [aws_security_group.terraform_sg.id]

  tags = {
    Name    = "terraform-project-2"
    Project = "terraform-project-2"
  }
}






