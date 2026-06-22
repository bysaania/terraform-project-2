# ---- AWS Region ------------------------------------------------
# Which AWS data center region to deploy into

variable "aws_region" {
  description = "Which AWS region to deploy resources into"
  default     = "us-east-1"
}


# ---- AMI ID ----------------------------------------------------
# AMI = Amazon Machine Image — the OS that gets installed on your server
# This ID is for Ubuntu 26.04 LTS in us-east-1 (Free tier)
#
# IMPORTANT: AMI IDs are region-specific.
# If you change aws_region above, you MUST find the matching AMI ID for that region.
# To find it: AWS Console → EC2 → Launch Instance → search "Ubuntu 26.04"
# and copy the AMI ID shown.

variable "ami_id" {
  description = "Ubuntu 26.04 LTS AMI ID (us-east-1 only — update if you change region)"
  default     = "ami-0b6d9d3d33ba97d99"
}

# ---- Instance Type ---------------------------------------------
# The hardware size of your server
# t3.micro = 1 vCPU, 1GB RAM — free tier eligible


variable "instance_type" {
  description = "EC2 instance type (t3.micro is free tier eligible)"
  default     = "t3.micro"
}



# ---- SSH Public Key Path ---------------------------------------
# The path to your PUBLIC key on your laptop
# Terraform reads this file and uploads the key to AWS
#
# If you don't have an SSH key yet, create one with:
#   ssh-keygen -t rsa -b 4096 -C "your@email.com"
# Then press Enter through all the prompts to use defaults.
# This creates:
#   ~/.ssh/id_rsa       ← your PRIVATE key (never share this)
#   ~/.ssh/id_rsa.pub   ← your PUBLIC key (this is what we upload)


variable "public_key_path" {
  description = "Path to your SSH public key file (the .pub file)"
  default     = "~/.ssh/id_rsa.pub"
}


