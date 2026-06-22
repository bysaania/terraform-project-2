# ============================================================
# outputs.tf — Values printed after terraform apply completes
#
# Outputs are like "return values" for your infrastructure.
# After Terraform finishes creating everything, it prints
# these values to your terminal so you know how to use what
# was just created.
#
# You can also retrieve them later with: $ terraform output
# ============================================================


# ---- Public IP Address -----------------------------------------
# The IP address AWS assigned to your EC2 instance
# You'll use this to SSH in and to open in a browser

output "instance_public_ip" {
  description = "The public IP address of your EC2 instance"
  value       = aws_instance.web.public_ip
}


# ---- Instance ID -----------------------------------------------
# AWS's unique identifier for this server

output "instance_id" {
  description = "The AWS instance ID (useful for finding it in the AWS Console)"
  value       = aws_instance.web.id
}



# ---- Ready-to-Run SSH Command ----------------------------------
# Terraform builds this string for you so you don't have to
# remember the exact SSH syntax after apply finishes

output "ssh_command" {
  description = "Copy and paste this command to SSH into your server"
  value       = "ssh -i ~/.ssh/id_rsa ubuntu@${aws_instance.web.public_ip}"
}


# ---- Web URL ---------------------------------------------------
# If you install a web server (like Nginx) on this instance,
# open this URL in your browser to see it

output "web_url" {
  description = "Open this in your browser after installing a web server"
  value       = "http://${aws_instance.web.public_ip}"
}


