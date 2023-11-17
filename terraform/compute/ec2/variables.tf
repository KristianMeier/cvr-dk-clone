variable "launch_template_id" {
  description = "value of the launch template id"
  type        = string
}

variable "public_subnet_id" {
  description = "value of the public subnet id"
  type        = string
}

variable "security_group_id" {
  description = "value of the security group id"
  type        = string
}

variable "dev_instance_tag_name" {
  description = "value of the dev instance tag name"
  type        = string
  default     = "dev-instance"
}

variable "dev_instance_eip_tag_name" {
  description = "value of the dev instance tag name"
  type        = string
  default     = "dev-instance-eip"

}