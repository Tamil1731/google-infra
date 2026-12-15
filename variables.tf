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
