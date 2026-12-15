variable "project_id" {
  type        = string
  description = "braided-topic-401514"
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}

variable "vm_name" {
  type    = string
  default = "vm-terraform"
}

variable "ssh_source_ranges" {
  description = "Trusted source CIDRs allowed to SSH"
  type        = list(string)
}
