locals {
  alb_security_group_tags = merge(
    var.tags,
    {
      ManagedBy   = "Terraform"
      Environment = var.environment
      Service     = var.service_name
    }
  )

  alb_ingress_is_restricted = (
    var.alb_listener_port == 443 &&
    length(var.alb_ingress_cidr_blocks) > 0 &&
    alltrue([
      for cidr in var.alb_ingress_cidr_blocks :
      can(cidrnetmask(cidr)) && cidr != "0.0.0.0/0"
    ])
  )
}

# TODO(reto): implementa este bloque
# resource "aws_security_group" "alb" {
# }