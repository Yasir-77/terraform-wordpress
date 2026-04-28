output "instance_public_ip" {
    description = "Public IP of the EC2 instance"
    value       = aws_instance.Wordpress.public_ip
  
}

output "Website_url" {
    description = "Website URL"
    value       = "http://${aws_instance.Wordpress.public_ip}"
    }