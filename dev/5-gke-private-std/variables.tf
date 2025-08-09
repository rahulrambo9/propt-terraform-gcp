variable "nodepool_name" {
  description = "proptuity-gke-nodepool"
  type        = string
}

variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "env" {
  description = "Environment name (e.g., dev, stage)"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "zones" {
  description = "List of zones"
  type        = list(string)
}

variable "network_name" {
  description = "VPC network name"
  type        = string
}

variable "subnet_name" {
  description = "Subnetwork name"
  type        = string
}

# variable "ip_range_pods" {
#   description = "Secondary IP range for pods"
#   type        = string
# }

# variable "ip_range_services" {
#   description = "Secondary IP range for services"
#   type        = string
# }

variable "node_machine_type" {
  description = "Node pool machine type"
  type        = string
  # default     = "e2-medium"
}

variable "master_authorized_networks" {
  description = "List of CIDR blocks with descriptions to allow access to GKE master endpoint"
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = []
}

variable "service_account_name" {
  description = "Name of the shared service account (without domain)"
  type        = string
}
