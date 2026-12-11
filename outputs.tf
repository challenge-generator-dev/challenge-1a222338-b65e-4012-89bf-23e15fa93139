# Salidas de la composición raíz.
#
# Se exponen identificadores, rangos y direcciones privadas para que otras
# capas puedan consumir la infraestructura. No se publican certificados,
# credenciales ni valores sensibles del proveedor.

output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones."
  value       = module.notifications.vpc_id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR asignado a la VPC del servicio."
  value       = module.notifications.vpc_cidr_block
}

output "availability_zones" {
  description = "Zonas de disponibilidad seleccionadas para el despliegue."
  value       = module.notifications.availability_zones
}

output "availability_zone_names" {
  description = "Nombres de las zonas de disponibilidad utilizables por el módulo."
  value       = module.notifications.availability_zone_names
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas del servicio."
  value       = module.notifications.private_subnet_ids
}

output "private_subnet_cidrs" {
  description = "Bloques CIDR calculados para las subredes privadas."
  value       = module.notifications.private_subnet_cidrs
}

output "private_subnet_availability_zones" {
  description = "Distribución de las subredes privadas entre zonas de disponibilidad."
  value       = module.notifications.private_subnet_availability_zones
}

output "alb_security_group_id" {
  description = "Grupo de seguridad que restringe el ingreso HTTPS al balanceador."
  value       = module.notifications.alb_security_group_id
}

output "service_security_group_id" {
  description = "Grupo de seguridad asociado a las instancias del servicio."
  value       = module.notifications.service_security_group_id
}

output "instance_ids" {
  description = "Identificadores de las instancias EC2 del servicio."
  value       = module.notifications.instance_ids
}

output "instance_private_ips" {
  description = "Direcciones IP privadas de las instancias registradas en el servicio."
  value       = module.notifications.instance_private_ips
}

output "service_private_endpoints" {
  description = "Puntos de conexión privados en formato host:puerto para consumir el servicio desde redes conectadas a la VPC."
  value       = [for private_ip in module.notifications.instance_private_ips : format("%s:%d", private_ip, var.application_port)]
}

output "service_health_check_path" {
  description = "Ruta HTTP utilizada para validar la salud de los nodos del servicio."
  value       = var.health_check_path
}