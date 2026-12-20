output "vpc_id" {
  description = "AWS VPC ID"
  value       = module.networking.vpc_id
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "EC2 Elastic IP address"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "Web application URL"
  value       = module.compute.application_url
}

output "s3_bucket_name" {
  description = "S3 application bucket name"
  value       = aws_s3_bucket.app.bucket
}