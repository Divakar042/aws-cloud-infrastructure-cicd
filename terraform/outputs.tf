output "instance_public_ip" {
  description = "Public IPv4 address of the demo EC2 instance."
  value       = aws_instance.web.public_ip
}
output "website_url" {
  description = "HTTP URL for the demo website."
  value       = "http://${aws_instance.web.public_ip}"
}
output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.demo.id
}
