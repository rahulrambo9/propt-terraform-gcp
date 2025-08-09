variable "project_id" {
    description = "GCP project ID"
    type = string
  
}
variable "region" {
  description = "GCP region for resources"
  type        = string
}

variable "env" {
  description = "Environment name (e.g., dev, stage, prod)"
  type        = string
}

variable "env_cidr" {
  description = "CIDR block offset to differentiate environments"
  type        = number
  default     = 10
}

variable "network_name" {
  description = "Custom VPC name (optional)"
  type        = string
  default     = ""
}

variable "enable_private_google_access" {
  description = "Allow private Google API access from private subnet"
  type        = bool
  default     = true
}

variable "auto_create_subnetworks" {
  description = "Whether to create default subnetworks automatically"
  type        = bool
  default     = false
}

variable "subnets" {
  description = "List of subnets with name, region, CIDR, etc."
  type = list(object({
    name        = string
    cidr        = string
    region      = string
    description = optional(string)
    is_private  = optional(bool)
    secondary_ranges = optional(list(object({
      range_name    = string
      ip_cidr_range = string
    })))
  }))
}
