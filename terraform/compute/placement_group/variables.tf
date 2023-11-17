variable "resource_type" {
  description = "The type of resource to create"
  type        = string
}

variable "placement_group_name" {
  description = "The name of the placement group"
  type        = string
  default     = "spread-placement-group"
}