variable "project_id" {
  description = "GCP project ID (set via TF_VAR_project_id or terraform.tfvars)"
  type        = string
}

variable "region" {
  description = "GCP region (europe-west9 = Paris, same city as AWS eu-west-3)"
  type        = string
  default     = "europe-west9"
}

variable "zone" {
  description = "GCP zone for the VM"
  type        = string
  default     = "europe-west9-a"
}

variable "static_ip" {
  description = "Optional: a specific IP to reserve (only works for an IP the project already uses). Leave null and Google picks one, which then stays fixed."
  type        = string
  default     = null
}

variable "machine_type" {
  description = "e2-small = 2 shared vCPU / 2 GB, roughly a t3.small"
  type        = string
  default     = "e2-small"
}
