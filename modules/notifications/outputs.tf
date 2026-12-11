# Salidas públicas del módulo de notificaciones.
# Cada valor se obtiene directamente del recurso que lo posee para que la
# composición raíz no dependa de detalles internos del aprovisionamiento.

output "vpc_id" {
  description = "Identificador de la VPC privada del servicio de notificaciones."
  value       = aws_vpc.notifications.id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio."
  value       = aws_vpc.notifications.cidr_block
}

output "availability_zones" {
  description = "Zonas de disponibilidad utilizables descubiertas en la región del proveedor."
  value       = data.aws_availability_zones.available.names
}

output "availability_zone_names" {
  description = "Nombres de las zonas disponibles, expuestos con una denominación explícita para los consumidores del módulo."
  value       = data.aws_availability_zones.available.names
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas, ordenados por la clave estable usada en for_each."
  value       = [for subnet in aws_subnet.private : subnet.id]
}

output "private_subnet_cidrs" {
  description = "Bloques CIDR asignados a las subredes privadas del servicio."
  value       = [for subnet in aws_subnet.private : subnet.cidr_block]
}

output "private_subnet_availability_zones" {
  description = "Zonas distintas en las que quedaron distribuidas las subredes privadas."
  value       = sort(distinct([for subnet in aws_subnet.private : subnet.availability_zone]))
}

output "alb_security_group_id" {
  description = "Identificador del grupo de seguridad que restringe el ingreso HTTPS al balanceador interno."
  value       = aws_security_group.alb.id
}

output "service_security_group_id" {
  description = "Identificador del grupo de seguridad asociado a las instancias del servicio."
  value       = aws_security_group.service.id
}

output "instance_ids" {
  description = "Identificadores de las instancias EC2 aprovisionadas para el servicio de notificaciones."
  value       = [for instance in aws_instance.notifications : instance.id]
}

output "instance_private_ips" {
  description = "Direcciones IPv4 privadas asignadas a las instancias, sin exponer direcciones públicas."
  value       = [for instance in aws_instance.notifications : instance.private_ip]
}