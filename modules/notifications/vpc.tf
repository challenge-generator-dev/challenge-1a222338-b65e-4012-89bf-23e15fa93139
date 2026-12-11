locals {
  vpc_tags = merge(
    var.tags,
    {
      ManagedBy   = "Terraform"
      Environment = var.environment
      Service     = var.service_name
      Name        = "${var.service_name}-${var.environment}-vpc"
    }
  )
}

# TODO(reto): implementa este bloque
# resource "aws_vpc" "notifications" {
# }