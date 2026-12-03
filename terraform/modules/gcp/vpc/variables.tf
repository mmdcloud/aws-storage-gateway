variable "vpc_name" {}
variable "delete_default_routes_on_create" {}
variable "auto_create_subnetworks" {}
variable "routing_mode" {}
variable "ip_cidr_ranges" {
  type = list(string)
}
variable "region" {}
variable "private_ip_google_access" {}
variable "firewall_data" {
  type = list(object({
    name          = string
    source_ranges = set(string)
    allow_list = set(object({
      protocol = string
      ports    = list(string)
    }))
  }))
}

variable "enable_flow_logs" {
  type        = bool
  description = "Enable VPC Flow Logs on the GCP subnetworks"
  default     = false
}

variable "flow_logs_aggregation_interval" {
  type        = string
  description = "Aggregation interval for GCP VPC Flow Logs"
  default     = "INTERVAL_5_MIN"
}

variable "flow_logs_sampling" {
  type        = number
  description = "Sampling rate (0.0 to 1.0) for GCP VPC Flow Logs"
  default     = 0.5
}

variable "flow_logs_metadata" {
  type        = string
  description = "Metadata configuration for GCP VPC Flow Logs"
  default     = "INCLUDE_ALL_METADATA"
}