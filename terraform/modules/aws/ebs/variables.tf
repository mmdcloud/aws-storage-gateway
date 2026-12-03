variable "name" {
  type        = string
  description = "Name tag for the EBS volume"
}

variable "availability_zone" {
  type        = string
  description = "The Availability Zone where the EBS volume will exist"
}

variable "size" {
  type        = number
  description = "The size of the EBS volume in GiBs"
  default     = null

  validation {
    condition     = var.size == null || var.size > 0
    error_message = "EBS volume size must be greater than 0 GiB."
  }
}

variable "type" {
  type        = string
  description = "The type of EBS volume (standard, gp2, gp3, io1, io2, sc1, or st1)"
  default     = "gp3"

  validation {
    condition     = contains(["standard", "gp2", "gp3", "io1", "io2", "sc1", "st1"], var.type)
    error_message = "EBS volume type must be one of: standard, gp2, gp3, io1, io2, sc1, st1."
  }
}

variable "iops" {
  type        = number
  description = "The amount of IOPS to provision for the disk (supported for gp3, io1, and io2)"
  default     = null
}

variable "throughput" {
  type        = number
  description = "The throughput that the volume supports, in MiB/s (only valid for gp3)"
  default     = null
}

variable "encrypted" {
  type        = bool
  description = "If true, the EBS volume will be encrypted at rest"
  default     = true
}

variable "kms_key_id" {
  type        = string
  description = "The ARN for the KMS encryption key (uses default AWS EBS key if null)"
  default     = null
}

variable "snapshot_id" {
  type        = string
  description = "A snapshot to base the EBS volume off of"
  default     = null
}

variable "multi_attach_enabled" {
  type        = bool
  description = "Specifies whether to enable Amazon EBS Multi-Attach (only valid for io2 volumes)"
  default     = null
}

variable "create_attachment" {
  type        = bool
  description = "Whether to attach the EBS volume to an EC2 instance (defaults to true if device_name is provided)"
  default     = null
}

variable "instance_id" {
  type        = string
  description = "ID of the EC2 instance to attach the volume to (leave null to create an unattached volume)"
  default     = null
}

variable "device_name" {
  type        = string
  description = "The device name to expose to the instance (e.g. /dev/sdb, /dev/sdf)"
  default     = null
}

variable "force_detach" {
  type        = bool
  description = "Set to true if you want to force the volume to detach"
  default     = false
}

variable "skip_destroy" {
  type        = bool
  description = "Set this to true if you do not wish to detach the volume from the instance to which it is attached at destroy time"
  default     = false
}

variable "stop_instance_before_detaching" {
  type        = bool
  description = "Set this to true to ensure that the target instance is stopped before trying to detach the volume"
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "A map of tags to assign to the EBS volume"
  default     = {}
}
