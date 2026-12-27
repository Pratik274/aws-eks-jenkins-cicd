variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name used in resource names"
  type        = string
  default     = "devops-project"
}

variable "my_ip" {
  description = "Your public IP in CIDR format, example 1.2.3.4/32"
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair name for Jenkins server"
  type        = string
}

variable "jenkins_instance_type" {
  description = "EC2 instance type for Jenkins"
  type        = string
  default     = "m7i-flex.large"
}
