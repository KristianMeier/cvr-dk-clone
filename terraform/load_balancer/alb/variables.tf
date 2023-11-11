variable "security_group_id" {
  description = "The security group id to use for the EC2 instances"
  type        = string
}

variable "mtc_public_subnet_id" {
  description = "value of the public subnet id"
  type        = string
}

variable "mtc_public_subnet_2_id" {
  description = "value of the public subnet 2 id"
  type        = string
}