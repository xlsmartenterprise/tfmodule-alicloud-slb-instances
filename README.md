# tfmodule-alicloud-slb-instances

Terraform module for creating and managing Alibaba Cloud Server Load Balancer (SLB) instances.

## Features

- Create internet-facing or internal load balancers
- Support for multiple load balancer specifications
- Flexible billing options (PayBySpec or PayByCLCU)
- VPC integration with VSwitch support
- Input validation for critical parameters

## Usage

### Example - Internet-Facing Load Balancer
```hcl
module "slb_internet" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-slb-instances"

  load_balancer_name   = "web-lb"
  address_type         = "internet"
  load_balancer_spec   = "slb.s2.small"
  instance_charge_type = "PayBySpec"
}
```

### Example - Internal-Facing Load Balancer
```hcl
module "slb_internal" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-slb-instances"

  load_balancer_name   = "internal-app-lb"
  address_type         = "intranet"
  load_balancer_spec   = "slb.s3.medium"
  vswitch_id           = "vsw-bp1xxxxxxxxxx"
  instance_charge_type = "PayBySpec"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| load_balancer_name | The name of the SLB load balancer | `string` | n/a | yes |
| address_type | The address type of the load balancer. Valid values: internet, intranet | `string` | `"internet"` | no |
| load_balancer_spec | The specification of the SLB instance. Valid values: slb.s1.small, slb.s2.small, slb.s2.medium, slb.s3.small, slb.s3.medium, slb.s3.large | `string` | `"slb.s1.small"` | no |
| vswitch_id | The VSwitch ID to launch the load balancer. Required when address_type is 'intranet' | `string` | `null` | no |
| instance_charge_type | The billing method of the load balancer. Valid values: PayBySpec, PayByCLCU | `string` | `"PayBySpec"` | no |

## Outputs

| Name | Description |
|------|-------------|
| load_balancer_id | The ID of the load balancer |
| load_balancer_name | The name of the load balancer |
| address | The IP address of the load balancer |
| address_type | The address type of the load balancer |
| load_balancer_spec | The specification of the load balancer |
| vswitch_id | The VSwitch ID of the load balancer |
| instance_charge_type | The billing method of the load balancer |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| alicloud | >= 1.230.0 |

## Billing Methods

- **PayBySpec**: Pay for a specific specification with fixed pricing
- **PayByCLCU**: Pay-as-you-go based on CLCUs (Capacity Load Balancer Units) consumed

## Important Notes

- When using `address_type = "intranet"`, you must provide a valid `vswitch_id`
- The VSwitch must be in the same VPC where you plan to deploy your backend servers
- Internet-facing load balancers will be assigned a public IP address automatically
- Load balancer specifications cannot be downgraded after creation

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.