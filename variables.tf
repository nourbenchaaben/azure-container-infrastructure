variable "container_cpu" {
}

variable "container_memory" {
}

variable "tags" {
  description = "Default tags to apply to all resources."
  type        = map(any)
}

