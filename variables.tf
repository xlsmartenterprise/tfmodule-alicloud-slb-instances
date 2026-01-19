variable "load_balancer_name" {
  description = "The name of the SLB load balancer"
  type        = string
}

variable "address_type" {
  description = "The address type of the load balancer. Valid values: internet, intranet"
  type        = string
  default     = "internet"

  validation {
    condition     = contains(["internet", "intranet"], var.address_type)
    error_message = "The address_type must be either 'internet' or 'intranet'."
  }
}

variable "load_balancer_spec" {
  description = "The specification of the SLB instance. Valid values: slb.s1.small, slb.s2.small, slb.s2.medium, slb.s3.small, slb.s3.medium, slb.s3.large"
  type        = string
  default     = "slb.s1.small"
}

variable "vswitch_id" {
  description = "The VSwitch ID to launch the load balancer. Required when address_type is 'intranet'"
  type        = string
  default     = null
}

variable "instance_charge_type" {
  description = "The billing method of the load balancer. Valid values: PayBySpec, PayByCLCU"
  type        = string
  default     = "PayBySpec"

  validation {
    condition     = contains(["PayBySpec", "PayByCLCU"], var.instance_charge_type)
    error_message = "The instance_charge_type must be either 'PayBySpec' or 'PayByCLCU'."
  }
}
