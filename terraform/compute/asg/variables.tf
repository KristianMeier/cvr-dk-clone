variable "public_subnet_id" {
  description = "value of the public subnet id"
  type        = string
}

variable "public_subnet_2_id" {
  description = "value of the public subnet 2 id"
  type        = string
}

variable "target_group_backend_arn" {
  description = "value of the backend target group arn"
  type        = string
}

variable "target_group_frontend_arn" {
  description = "value of the frontend target group arn"
  type        = string
}

variable "launch_template_id" {
  description = "value of the launch template id"
  type        = string
}

variable "resource_type" {
  description = "value of the resource type"
  type        = string
}

variable "adjustment_type" {
  description = "The type of adjustment"
  type        = string
  default     = "ChangeInCapacity"
}

variable "cooldown" {
  description = "The amount of time, in seconds, after a scaling activity completes before another scaling activity can start"
  type        = number
  default     = 300
}