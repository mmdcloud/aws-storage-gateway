variable "alarm_name" {
  type        = string
  description = "The descriptive name for the alarm"
}

variable "comparison_operator" {
  type        = string
  description = "The arithmetic operation to use when comparing the specified Statistic and Threshold"
}

variable "evaluation_periods" {
  type        = number
  description = "The number of periods over which data is compared to the specified threshold"
}

variable "metric_name" {
  type        = string
  description = "The name for the alarm's associated metric"
}

variable "namespace" {
  type        = string
  description = "The namespace for the alarm's associated metric"
}

variable "period" {
  type        = number
  description = "The period in seconds over which the specified statistic is applied"
}

variable "statistic" {
  type        = string
  description = "The statistic to apply to the alarm's associated metric (SampleCount, Average, Sum, Minimum, Maximum)"
  default     = null
}

variable "extended_statistic" {
  type        = string
  description = "The percentile statistic for the metric associated with the alarm"
  default     = null
}

variable "threshold" {
  type        = number
  description = "The value against which the specified statistic is compared"
}

variable "alarm_description" {
  type        = string
  description = "The description for the alarm"
  default     = null
}

variable "alarm_actions" {
  type        = list(string)
  description = "The list of actions to execute when this alarm transitions into an ALARM state"
  default     = []
}

variable "ok_actions" {
  type        = list(string)
  description = "The list of actions to execute when this alarm transitions into an OK state"
  default     = []
}

variable "dimensions" {
  type        = map(string)
  description = "The dimensions for the alarm's associated metric"
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "A map of tags to assign to the alarm"
  default     = {}
}
