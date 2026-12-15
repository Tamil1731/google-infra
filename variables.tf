
variable "project_id" {
  type        = string
  description = "Google Cloud project ID"
}

variable "region" {
  type        = string
  description = "GCP region"
  default     = "asia-south1"
}

variable "zone" {
  type        = string
  description = "GCP zone"
  default     = "asia-south1-a"
}

variable "vm_name" {
  type        = string
  description = "Compute Engine VM name"
  default     = "my-vm"
}

variable "machine_type" {
  type        = string
  description = "Compute Engine machine type"
  default     = "e2-micro"
}

variable "ssh_source_ranges" {
  type        = list(string)
  description = "Public IP ranges allowed to access SSH"

  validation {
    condition = alltrue([
      for cidr in var.ssh_source_ranges :
      can(cidrnetmask(cidr))
    ])
    error_message = "Provide valid CIDR ranges, such as your-public-IP/32."
  }
}
