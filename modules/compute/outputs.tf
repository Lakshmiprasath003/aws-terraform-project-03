output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "elastic_ip" {
  description = "EC2 Elastic IP address"
  value       = aws_eip.web.public_ip
}

output "application_url" {
  description = "Web application URL"
  value       = "http://${aws_eip.web.public_ip}"
}