# Contrato de entrada de la composición raíz del servicio de notificaciones.
# Este archivo solo declara configuración no sensible. Las credenciales se
# resuelven mediante la cadena estándar de AWS y el certificado ACM y la AMI
# se suministran por ambiente en environments/<ambiente>/terraform.tfvars.
# El balanceador interno se define como aws_lb en el módulo modules/notifications,
# con su listener HTTPS, y su ingreso se limita a alb_ingress_cidr_blocks.

terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

variable "aws_region" {
  description = "Región lógica de AWS usada para validar zonas de disponibilidad y etiquetar los recursos. Debe coincidir con la región configurada en providers.tf."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.aws_region))
    error_message = "aws_region debe ser un identificador de región válido, por ejemplo us-east-1, eu-west-1 o us-gov-west-1."
  }
}

variable "environment" {
  description = "Nombre corto del ambiente desplegado. Forma parte de los nombres y etiquetas de todos los recursos."
  type        = string
  default     = "dev"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,15}$", var.environment))
    error_message = "environment debe tener entre 2 y 16 caracteres, comenzar con una letra minúscula y contener solo letras, números o guiones."
  }
}

variable "service_name" {
  description = "Nombre lógico del servicio. Se utiliza para construir nombres legibles sin acoplarlos a un ambiente concreto."
  type        = string
  default     = "notifications"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.service_name))
    error_message = "service_name debe tener entre 3 y 30 caracteres, usar minúsculas, números o guiones, y comenzar y terminar con un carácter alfanumérico."
  }
}

variable "vpc_cidr" {
  description = "Bloque IPv4 CIDR de la VPC. Debe dejar capacidad suficiente para las subredes privadas calculadas por el módulo."
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr debe ser un bloque CIDR IPv4 válido, por ejemplo 10.20.0.0/16."
  }
}

variable "availability_zone_count" {
  description = "Cantidad de zonas de disponibilidad en las que se distribuyen las subredes privadas y las instancias."
  type        = number
  default     = 2

  validation {
    condition     = floor(var.availability_zone_count) == var.availability_zone_count && var.availability_zone_count >= 2 && var.availability_zone_count <= 4
    error_message = "availability_zone_count debe ser un entero entre 2 y 4 para mantener alta disponibilidad sin sobredimensionar la red."
  }
}

variable "availability_zones" {
  description = "Lista opcional de zonas de disponibilidad. Si queda vacía, el módulo selecciona zonas disponibles de forma determinista según availability_zone_count."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for zone in var.availability_zones :
      can(regex("^[a-z]{2}(-[a-z]+)+-[0-9][a-z]$", zone))
    ])
    error_message = "Cada elemento de availability_zones debe tener un nombre válido, por ejemplo us-east-1a."
  }
}

variable "private_subnet_newbits" {
  description = "Bits adicionales que se agregan al prefijo de la VPC al calcular cada subred privada con cidrsubnet. Con /16 y 4 bits se obtienen subredes /20."
  type        = number
  default     = 4

  validation {
    condition     = floor(var.private_subnet_newbits) == var.private_subnet_newbits && var.private_subnet_newbits >= 2 && var.private_subnet_newbits <= 8
    error_message = "private_subnet_newbits debe ser un entero entre 2 y 8."
  }
}

variable "alb_ingress_cidr_blocks" {
  description = "Rangos IPv4 privados autorizados para alcanzar el balanceador interno por HTTPS. No se admite exposición abierta a Internet."
  type        = list(string)
  default     = ["10.0.0.0/8"]

  validation {
    condition = alltrue([
      for cidr in var.alb_ingress_cidr_blocks :
      can(cidrnetmask(cidr)) && cidr != "0.0.0.0/0"
    ])
    error_message = "Cada rango de alb_ingress_cidr_blocks debe ser un CIDR IPv4 válido y ninguno puede ser 0.0.0.0/0."
  }
}

variable "alb_listener_port" {
  description = "Puerto del listener del balanceador. La arquitectura solo admite HTTPS en el puerto 443; no se crean listeners HTTP."
  type        = number
  default     = 443

  validation {
    condition     = var.alb_listener_port == 443
    error_message = "alb_listener_port debe ser 443 porque el balanceador interno solo expone HTTPS."
  }
}

variable "application_port" {
  description = "Puerto no privilegiado en el que las instancias atienden el tráfico reenviado por el balanceador."
  type        = number
  default     = 8080

  validation {
    condition     = floor(var.application_port) == var.application_port && var.application_port >= 1024 && var.application_port <= 65535
    error_message = "application_port debe ser un puerto entero no privilegiado entre 1024 y 65535."
  }
}

variable "ami_id" {
  description = "AMI de Amazon Linux o de la imagen corporativa del servicio. Se suministra por ambiente; null permite validar la composición antes de fijar una imagen."
  type        = string
  default     = null

  validation {
    condition     = var.ami_id == null || can(regex("^ami-[0-9a-f]{8}([0-9a-f]{9})?$", var.ami_id))
    error_message = "ami_id debe tener el formato ami- seguido de 8 o 17 caracteres hexadecimales, o ser null durante la validación inicial."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 para los nodos del servicio. El valor predeterminado es apto para pruebas de pequeña capacidad."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener el formato familia.tamaño, por ejemplo t3.micro o m6i.large."
  }
}

variable "instance_count" {
  description = "Cantidad de instancias EC2 registradas en el grupo de destino. Debe ser al menos una para que el servicio tenga capacidad disponible."
  type        = number
  default     = 2

  validation {
    condition     = floor(var.instance_count) == var.instance_count && var.instance_count >= 1 && var.instance_count <= 10
    error_message = "instance_count debe ser un entero entre 1 y 10."
  }
}