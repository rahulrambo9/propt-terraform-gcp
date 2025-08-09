variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "network_name" {
  type = string
}

variable "firewall_rules" {
  type = list(object({
    name        = string
    description = optional(string)
    direction   = string
    priority    = optional(number)
    ranges      = optional(list(string))
    allow       = optional(list(object({ protocol = string, ports = optional(list(string)) })))
    deny        = optional(list(object({ protocol = string, ports = optional(list(string)) })))
    target_tags = optional(list(string))
    log_config  = optional(object({ metadata = string }))
  }))
}
