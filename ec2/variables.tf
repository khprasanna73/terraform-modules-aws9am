# Instance variables
variable "instance_type" {
  description = "The type of instance to create"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the instance"
  type        = map(string)
  default     = {}
}

# Security Group Variables

variable "sg_name" {
  description = "The name of the security group"
  type        = list(object({
    name        = string
    description = string
  }))
}

variable "sg_ingress" {
  description = "The ingress rules for the security group"
  type        = list(object({
  port        = number
  description = string
  }))
}

variable "vpc_tag" {
  description = "The tag to filter the VPC"
  type        = list(object({
    key   = string
    value = string
  }))
}

variable "security_group_ids" {
  type        = list(string)
  description = "List of VPC security group IDs to assign to the instance"
}