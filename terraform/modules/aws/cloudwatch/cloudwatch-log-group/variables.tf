variable "log_group_name" {
  type        = string
  description = "The name of the CloudWatch log group"
}

variable "retention_in_days" {
  type        = number
  description = "Specifies the number of days you want to retain log events in the specified log group"
  default     = 90
}

variable "skip_destroy" {
  type        = bool
  description = "Set to true if you do not wish the log group to be deleted at destroy time"
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "A map of tags to assign to the log group"
  default     = {}
}
