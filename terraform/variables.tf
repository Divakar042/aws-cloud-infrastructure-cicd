variable "aws_region" {
  description = "AWS region for the demo infrastructure."
  type        = string
  default     = "ap-south-1"
}
variable "environment" {
  description = "Environment tag."
  type        = string
  default     = "learning"
}
variable "instance_type" {
  description = "EC2 instance type; check current pricing before deployment."
  type        = string
  default     = "t3.micro"
}
variable "my_ip_cidr" {
  description = "Your public IPv4 in /32 CIDR notation for SSH access."
  type        = string
  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0)) && can(regex("/32$", var.my_ip_cidr))
    error_message = "Provide one valid IPv4 address with /32, for example 203.0.113.10/32."
  }
}
