output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "elastic_ip" {
  description = "Public Elastic IP address"
  value       = aws_eip.web.public_ip
}

output "application_url" {
  description = "URL of the deployed web application"
  value       = "http://${aws_eip.web.public_ip}"
}

output "s3_bucket_name" {
  description = "Name of the application S3 bucket"
  value       = aws_s3_bucket.app.id
}
