# Instance variables
variable "instance_type" {
  description = "The type of instance to create"
  type        = string
}

variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the instance"
  type        = map(string)
}

# Security group variables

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
  description = "The tag of the VPC to associate with the security group"
  type        = list(object({
    key   = string
    value = string
  }))
}