variable "vpc_id" {
  type        = string
  description = "VPC ID for the ALB and ASG"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnet IDs for ALB"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for ASG instances"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type for ASG"
}

variable "desired_capacity" {
  type        = number
  default     = 2
  description = "Desired number of instances in ASG"
}

variable "min_size" {
  type        = number
  default     = 1
  description = "Minimum number of instances in ASG"
}

variable "max_size" {
  type        = number
  default     = 3
  description = "Maximum number of instances in ASG"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for EC2 instances"
}

variable "sg_id" {
  type        = string
  description = "Security Group ID for ALB and EC2 instances"
}

variable "node_group_name" {
  type        = string
  default     = "reddit-node-group"
}

