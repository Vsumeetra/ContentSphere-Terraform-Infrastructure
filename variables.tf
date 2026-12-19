variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "student_name" {
  description = "Student name"
  type        = string
}

variable "batch_code" {
  description = "IT Vedant batch code"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "Development"
}
