variable "instance_type" {
  type    = string
  default = "t3.micro"
  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "t3.micro, t3.small 둘 중 하나는 골라"
  }
}

variable "service_port" {
  type    = number
  default = 8080

  validation {
    condition     = 0 < var.service_port && var.service_port < 65535
    error_message = "포트 범위 틀림 다시해 ${var.service_port}"
  }
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/32"]

  validation {
    condition     = length(var.cidr_blocks) > 0
    error_message = "cidr_blocks는 최소 1개 이상의 CIDR을 포함해야 한다."
  }
}