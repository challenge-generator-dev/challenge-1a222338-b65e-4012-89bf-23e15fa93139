locals {
  private_subnet_zone_candidates = distinct(
    length(var.availability_zones) > 0
    ? var.availability_zones
    : data.aws_availability_zones.available.names
  )

  private_subnet_selected_zones = slice(
    local.private_subnet_zone_candidates,
    0,
    min(
      var.availability_zone_count,
      length(local.private_subnet_zone_candidates)
    )
  )

  private_subnet_cidrs = {
    for index, zone in local.private_subnet_selected_zones :
    zone => try(
      cidrsubnet(var.vpc_cidr, var.private_subnet_newbits, index),
      null
    )
  }

  # El centinela permite que una ausencia total de zonas produzca un fallo
  # asociado al recurso; un for_each vacío, por sí solo, no evalúa precondiciones.
  private_subnet_for_each = (
    length(local.private_subnet_cidrs) > 0
    ? local.private_subnet_cidrs
    : tomap({ "__capacity_guard__" = null })
  )

  private_subnet_common_tags = merge(
    var.tags,
    {
      ManagedBy   = "Terraform"
      Environment = var.environment
      Service     = var.service_name
    }
  )
}

# TODO(reto): implementa este bloque
# resource "aws_subnet" "private" {
# }