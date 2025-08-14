variable "project_id" {
  type    = string
  default = "seventh-dryad-467217-n4"
}

variable "region" {
  type    = string
  default = "us-east1"
}

variable "vpc_name" {
  type    = string
  default = "default"
}

variable "subnet_name" {
  type    = string
  default = "default"
}

variable "machine_type" {
  type = string
  default = "e2-small"
}

variable "zone" {
  type    = string
  default = "us-east1-c"
}

variable "bucket_name" {
  type = string
}

variable "location" {
  type    = string
  default = "US"
}

variable "vm_config" {
  description = "Map of VM configurations"
  type = map(object({
    name         = string
    image        = string
    disk_size = number
  }))
}