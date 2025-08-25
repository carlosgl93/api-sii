variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region for resources"
  type        = string
  default     = "us-central1"
}

variable "service_name" {
  description = "Name of the Cloud Run service"
  type        = string
  default     = "sii-api"
}

variable "image_url" {
  description = "Container image URL"
  type        = string
}

variable "min_instances" {
  description = "Minimum number of instances"
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "Maximum number of instances"
  type        = number
  default     = 1
}

variable "cpu_limit" {
  description = "CPU limit for each instance"
  type        = string
  default     = "1000m"
}

variable "memory_limit" {
  description = "Memory limit for each instance"
  type        = string
  default     = "128Mi"
}

variable "env_vars" {
  description = "Environment variables for the service"
  type        = map(string)
  default     = {}
}
