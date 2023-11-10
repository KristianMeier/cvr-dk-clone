variable kkm_root_A_record {
    description = "The name of the root A record"
    type        = string
}

variable kkm_www_A_record {
    description = "The name of the www A record"
    type        = string
}

variable "cert_validation_1" {
  description = "The name of the cert validation 1 record"
  type        = any
}

variable "cert_validation_2" {
  description = "The name of the cert validation 2 record"
  type        = any
}

variable "kkm_zone_id" {
  description = "The name of the zone"
  type        = string
}