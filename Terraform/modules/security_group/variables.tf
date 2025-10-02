variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "sg_name" {
  description = "Name for the security group"
  type        = string
}

variable "allowed_ports" {
  description = "List of allowed ingress ports"
  type        = list(number)
}

variable "allowed_cidr_blocks" {
  description = "List of allowed CIDR blocks for ingress"
  type        = list(string)
}