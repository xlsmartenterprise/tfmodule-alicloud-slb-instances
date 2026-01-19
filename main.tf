resource "alicloud_slb_load_balancer" "load_balancer" {
  load_balancer_name   = var.load_balancer_name
  address_type         = var.address_type
  load_balancer_spec   = var.load_balancer_spec
  vswitch_id           = var.vswitch_id
  instance_charge_type = var.instance_charge_type
}
