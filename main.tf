# Composición raíz del servicio de notificaciones.
#
# Esta capa no crea recursos de AWS directamente: traduce las entradas de la
# raíz al contrato del módulo y centraliza las etiquetas comunes. La
# autenticación se resuelve con la cadena estándar de credenciales del
# proveedor; aquí no se declaran secretos ni configuración de backend.

locals {
  common_tags = merge(
    {
      ManagedBy   = "Terraform"
      Service     = var.service_name
      Environment = var.environment
    },
    var.tags
  )
}

module "notifications" {
  source = "./modules/notifications"

  aws_region   = var.aws_region
  environment  = var.environment
  service_name = var.service_name

  vpc_cidr                = var.vpc_cidr
  availability_zone_count = var.availability_zone_count
  availability_zones      = var.availability_zones
  private_subnet_newbits  = var.private_subnet_newbits

  alb_ingress_cidr_blocks = var.alb_ingress_cidr_blocks
  alb_listener_port       = var.alb_listener_port
  application_port        = var.application_port

  ami_id               = var.ami_id
  instance_type        = var.instance_type
  instance_count       = var.instance_count
  root_volume_size_gib = var.root_volume_size_gib
  root_volume_type     = var.root_volume_type

  health_check_path                = var.health_check_path
  health_check_interval            = var.health_check_interval
  health_check_timeout             = var.health_check_timeout
  health_check_healthy_threshold   = var.health_check_healthy_threshold
  health_check_unhealthy_threshold = var.health_check_unhealthy_threshold
  deregistration_delay             = var.deregistration_delay

  alb_idle_timeout = var.alb_idle_timeout
  certificate_arn  = var.certificate_arn
  ssl_policy       = var.ssl_policy

  # El módulo fusiona estas etiquetas con las suyas y valida que no existan
  # claves reservadas por AWS antes de aplicarlas a los recursos.
  tags = local.common_tags
}