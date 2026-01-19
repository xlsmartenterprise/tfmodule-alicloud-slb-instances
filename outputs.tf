output "load_balancer_id" {
  description = "The ID of the load balancer"
  value       = alicloud_slb_load_balancer.load_balancer.id
}

output "address" {
  description = "The IP address of the load balancer"
  value       = alicloud_slb_load_balancer.load_balancer.address
}

output "instance_charge_type" {
  description = "The billing method of the load balancer"
  value       = alicloud_slb_load_balancer.load_balancer.instance_charge_type
}
