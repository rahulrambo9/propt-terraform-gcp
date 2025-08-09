variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "zone" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "machine_type" {
  type = string
}

variable "boot_disk_image" {
  type = string
}

variable "boot_disk_size" {
  type    = number
  default = 20
}

variable "boot_disk_type" {
  type    = string
  default = "pd-standard"
}

variable "data_disk_size" {
  type = number
}

variable "data_disk_type" {
  type    = string
  default = "pd-standard"
}

variable "subnetwork_self_link" {
  type = string
}

variable "service_account_email" {
  type = string
}

variable "network_tags" {
  type    = list(string)
  default = []
}
