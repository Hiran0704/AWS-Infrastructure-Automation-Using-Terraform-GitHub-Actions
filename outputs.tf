output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "Public Elastic IP address"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "URL of the deployed web application"
  value       = module.compute.application_url
}

output "s3_bucket_name" {
  description = "Name of the application S3 bucket"
  value       = module.compute.s3_bucket_name
}
