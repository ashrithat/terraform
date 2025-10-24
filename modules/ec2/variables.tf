# modules/ec2/variables.tf
variable "instances_map" {
  description = "Map of instance definitions. Key used as Name tag and map key. Example: { server1 = { ami = \"ami-...\", instance_type = \"t3.micro\" } }"
  type        = map(object({
    ami                 = string
    instance_type       = optional(string)
    subnet_id           = optional(string)
    key_name            = optional(string)
    security_group_ids  = optional(list(string))
    user_data           = optional(string)
    tags                = optional(map(string))
  }))
}

variable "default_instance_type" {
  description = "Default instance type if not set per instance"
  type        = string
  default     = "t2.micro"
}

variable "default_subnet_id" {
  description = "Default subnet to use if instance doesn't specify"
  type        = string
  default     = ""
}

variable "default_security_group_ids" {
  description = "Default SG IDs list if instance doesn't specify"
  type        = list(string)
  default     = []
}
