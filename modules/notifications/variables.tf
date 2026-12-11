# Contrato de entrada del módulo de notificaciones.
# Las validaciones se centralizan aquí para que tanto la composición raíz como
# las pruebas del módulo reciban los mismos errores accionables antes del plan.

variable "aws_region" {
  description = "Región en la que se interpretan las zonas de disponibilidad y se construye la identidad regional de los recursos."
  type        = string

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.aws_region))
    error_message = "aws_region debe ser un identificador de región de AWS válido."
  }
}

variable "environment" {
  description = "Ambiente lógico del despliegue, utilizado en nombres y etiquetas comunes."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,15}$", var.environment))
    error_message = "environment debe tener entre 2 y 16 caracteres y usar únicamente minúsculas, números o guiones."
  }
}

variable "service_name" {
  description = "Nombre corto del servicio que se aprovisiona dentro del módulo."
  type        = string
  default     = "notifications"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.service_name))
    error_message = "service_name debe ser un nombre DNS corto de entre 3 y 30 caracteres."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC que contiene las subredes privadas del servicio."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr debe ser un CIDR IPv4 válido y utilizable por cidrnetmask."
  }
}

variable "availability_zone_count" {
  description = "Número de zonas de disponibilidad que se usarán cuando no se entregue una lista explícita."
  type        = number
  default     = 2

  validation {
    condition     = floor(var.availability_zone_count) == var.availability_zone_count && var.availability_zone_count >= 2 && var.availability_zone_count <= 4
    error_message = "El módulo requiere entre 2 y 4 zonas de disponibilidad."
  }
}

variable "availability_zones" {
  description = "Zonas de disponibilidad explícitas y opcionales. Una lista vacía delega la selección en el origen de datos de zonas disponibles."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for zone in var.availability_zones :
      can(regex("^[a-z]{2}(-[a-z]+)+-[0-9][a-z]$", zone))
    ])
    error_message = "Todas las zonas de disponibilidad deben tener un nombre válido, por ejemplo us-east-1a."
  }
}

variable "private_subnet_newbits" {
  description = "Cantidad de bits que cidrsubnet agrega al prefijo de la VPC para construir cada subred privada."
  type        = number
  default     = 4

  validation {
    condition     = floor(var.private_subnet_newbits) == var.private_subnet_newbits && var.private_subnet_newbits >= 2 && var.private_subnet_newbits <= 8
    error_message = "private_subnet_newbits debe ser un entero entre 2 y 8."
  }
}

variable "alb_ingress_cidr_blocks" {
  description = "Rangos de origen permitidos hacia el puerto HTTPS del balanceador interno. La exposición 0.0.0.0/0 está prohibida."
  type        = list(string)

  validation {
    condition = alltrue([
      for cidr in var.alb_ingress_cidr_blocks :
      can(cidrnetmask(cidr)) && cidr != "0.0.0.0/0"
    ])
    error_message = "Los rangos de ingreso deben ser CIDR IPv4 válidos y no pueden abrir el balanceador a 0.0.0.0/0."
  }
}

variable "alb_listener_port" {
  description = "Puerto de entrada del balanceador interno. El contrato del módulo no admite listeners sin cifrar."
  type        = number
  default     = 443

  validation {
    condition     = var.alb_listener_port == 443
    error_message = "El listener del balanceador debe usar exclusivamente el puerto HTTPS 443."
  }
}

variable "application_port" {
  description = "Puerto de aplicación que se abre en el grupo de seguridad del servicio únicamente para tráfico originado en el balanceador."
  type        = number
  default     = 8080

  validation {
    condition     = floor(var.application_port) == var.application_port && var.application_port >= 1024 && var.application_port <= 65535
    error_message = "application_port debe ser un entero entre 1024 y 65535."
  }
}

variable "ami_id" {
  description = "Identificador de la AMI usada por las instancias. Los ambientes reales deben suministrarlo; null facilita validaciones y pruebas con proveedores simulados."
  type        = string
  default     = null

  validation {
    condition     = var.ami_id == null || can(regex("^ami-[0-9a-f]{8}([0-9a-f]{9})?$", var.ami_id))
    error_message = "ami_id debe ser null o un identificador AMI con 8 o 17 dígitos hexadecimales después del prefijo ami-."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 utilizado por todos los nodos del servicio."
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener el formato familia.tamaño de una instancia EC2."
  }
}

variable "instance_count" {
  description = "Cantidad de nodos de cómputo que se crean y registran detrás del balanceador."
  type        = number
  default     = 2

  validation {
    condition     = floor(var.instance_count) == var.instance_count && var.instance_count >= 1 && var.instance_count <= 10
    error_message = "instance_count debe ser un entero entre 1 y 10."
  }
}

variable "root_volume_size_gib" {
  description = "Capacidad del volumen raíz en GiB. El tamaño no sustituye la obligación de cifrar el volumen en la definición de las instancias."
  type        = number
  default     = 20

  validation {
    condition     = floor(var.root_volume_size_gib) == var.root_volume_size_gib && var.root_volume_size_gib >= 8 && var.root_volume_size_gib <= 200
    error_message = "root_volume_size_gib debe ser un entero entre 8 y 200."
  }
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS para el disco raíz de las instancias."
  type        = string
  default     = "gp3"

  validation {
    condition     = contains(["gp3", "gp2"], var.root_volume_type)
    error_message = "root_volume_type solo admite gp3 o gp2."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP de salud que consulta el grupo de destino. Debe ser una ruta absoluta, sin espacios ni parámetros."
  type        = string
  default     = "/health"

  validation {
    condition     = can(regex("^/[A-Za-z0-9._~/-]*$", var.health_check_path)) && length(var.health_check_path) <= 128 && !strcontains(var.health_check_path, "..")
    error_message = "health_check_path debe ser una ruta absoluta segura de hasta 128 caracteres."
  }
}

variable "health_check_interval" {
  description = "Frecuencia en segundos de las comprobaciones de salud."
  type        = number
  default     = 30

  validation {
    condition     = floor(var.health_check_interval) == var.health_check_interval && var.health_check_interval >= 5 && var.health_check_interval <= 300
    error_message = "health_check_interval debe ser un entero entre 5 y 300 segundos."
  }
}

variable "health_check_timeout" {
  description = "Tiempo de espera en segundos de cada comprobación de salud. El plan debe rechazar valores mayores o iguales al intervalo."
  type        = number
  default     = 5

  validation {
    condition     = floor(var.health_check_timeout) == var.health_check_timeout && var.health_check_timeout >= 2 && var.health_check_timeout <= 120
    error_message = "health_check_timeout debe ser un entero entre 2 y 120 segundos."
  }
}

variable "health_check_healthy_threshold" {
  description = "Número de respuestas correctas consecutivas requeridas para recuperar una instancia en el balanceo."
  type        = number
  default     = 2

  validation {
    condition     = floor(var.health_check_healthy_threshold) == var.health_check_healthy_threshold && var.health_check_healthy_threshold >= 2 && var.health_check_healthy_threshold <= 10
    error_message = "health_check_healthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "health_check_unhealthy_threshold" {
  description = "Número de fallos consecutivos requeridos para marcar una instancia como no saludable."
  type        = number
  default     = 2

  validation {
    condition     = floor(var.health_check_unhealthy_threshold) == var.health_check_unhealthy_threshold && var.health_check_unhealthy_threshold >= 2 && var.health_check_unhealthy_threshold <= 10
    error_message = "health_check_unhealthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "deregistration_delay" {
  description = "Tiempo de drenaje de conexiones, expresado en segundos, antes de retirar definitivamente una instancia del grupo de destino."
  type        = number
  default     = 30

  validation {
    condition     = floor(var.deregistration_delay) == var.deregistration_delay && var.deregistration_delay >= 0 && var.deregistration_delay <= 3600
    error_message = "deregistration_delay debe ser un entero entre 0 y 3600 segundos."
  }
}

variable "alb_idle_timeout" {
  description = "Tiempo de inactividad en segundos permitido por el balanceador para una conexión establecida."
  type        = number
  default     = 60

  validation {
    condition     = floor(var.alb_idle_timeout) == var.alb_idle_timeout && var.alb_idle_timeout >= 1 && var.alb_idle_timeout <= 4000
    error_message = "alb_idle_timeout debe ser un entero entre 1 y 4000 segundos."
  }
}

variable "certificate_arn" {
  description = "ARN del certificado ACM asociado al listener HTTPS. Debe corresponder a la misma región y cuenta en las que se despliega el balanceador."
  type        = string
  default     = null

  validation {
    condition     = var.certificate_arn == null || can(regex("^arn:aws[a-z-]*:acm:[a-z0-9-]+:[0-9]{12}:certificate/[0-9A-Za-z-]+$", var.certificate_arn))
    error_message = "certificate_arn debe ser null o un ARN válido de un certificado de ACM."
  }
}

variable "ssl_policy" {
  description = "Política TLS aplicada al listener HTTPS. Las políticas heredadas basadas en TLS 1.0 o TLS 1.1 no son válidas."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"

  validation {
    condition     = can(regex("^ELBSecurityPolicy-(TLS13-1-[23]|TLS-1-2|FS-1-2)-[A-Za-z0-9-]+$", var.ssl_policy))
    error_message = "ssl_policy debe ser una política ELB compatible con TLS 1.2 o superior."
  }
}

variable "tags" {
  description = "Etiquetas adicionales que se fusionan con las etiquetas comunes del módulo sin permitir claves reservadas por AWS."
  type        = map(string)
  default     = {}

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 &&
      length(key) <= 128 &&
      length(value) <= 256 &&
      !can(regex("^aws:", lower(key)))
    ])
    error_message = "tags contiene una clave vacía, demasiado larga o reservada por AWS, o un valor que supera 256 caracteres."
  }
}