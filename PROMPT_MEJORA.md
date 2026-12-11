# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/notifications/vpc.tf` — La pieza p2 (Diseño de direccionamiento y servicios DNS de VPC, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/private_subnets.tf` — La pieza p3 (Subneteo determinista y distribución multi-zona, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/alb_security_group.tf` — La pieza p4 (Restricción de ingreso HTTPS al balanceador, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/service_security_group.tf` — La pieza p5 (Aislamiento del cómputo mediante grupos de seguridad encadenados, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/notifications/instances.tf` — La pieza p6 (Aprovisionamiento seguro de cómputo EC2, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración inicial de Terraform — objetivo: Configurar el entorno de Terraform para trabajar con AWS y preparar el proyecto para el aprovisionamiento. — entregable (NO resolver): Configuración raíz de Terraform versionada, con versiones fijadas, proveedor AWS, estado remoto y descubrimiento validado de zonas disponibles.
- Fase 2: Aprovisionamiento de la red — objetivo: Crear la configuración de red necesaria para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad. — entregable (NO resolver): Código Terraform de red con VPC, subredes privadas distribuidas entre zonas y grupos de seguridad separados para balanceador y servicio.
- Fase 3: Aprovisionamiento del computo — objetivo: Crear la configuración de computo necesaria para el servicio de notificaciones, incluyendo instancias EC2 y balanceadores de carga. — entregable (NO resolver): Código Terraform de cómputo con instancias EC2 privadas, balanceador interno, grupo de destino, listener HTTPS y registro de instancias.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: variables.tf ===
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

// === ARCHIVO: modules/notifications/variables.tf ===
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

// === ARCHIVO: modules/notifications/availability_zones.tf ===
# Fuente única de descubrimiento regional para toda la topología de red.
# La consulta no se envuelve en try(): los errores de autenticación, autorización
# o conectividad del proveedor deben conservar su diagnóstico original.
data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }

  lifecycle {
    postcondition {
      condition     = length(self.names) >= 2
      error_message = "Capacidad regional insuficiente: se requieren al menos dos zonas de disponibilidad en estado available que no requieran opt-in."
    }
  }
}

// === ARCHIVO: modules/notifications/vpc.tf ===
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

// === ARCHIVO: modules/notifications/private_subnets.tf ===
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

// === ARCHIVO: modules/notifications/alb_security_group.tf ===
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

// === ARCHIVO: modules/notifications/service_security_group.tf ===
# El cómputo queda aislado de Internet: el único ingreso es el puerto de
# aplicación y su origen es el grupo de seguridad del balanceador interno.
# No se declaran reglas para CIDR públicos ni para puertos administrativos.
# TODO(reto): implementa este bloque
# resource "aws_security_group" "service" {
# }
>>>

// === ARCHIVO: modules/notifications/instances.tf ===
# No se interceptan las llamadas de aprovisionamiento: los errores del
# proveedor, como InvalidAMIID.NotFound o InsufficientInstanceCapacity,
# deben conservarse como diagnósticos en lugar de ocultarse.
# TODO(reto): implementa este bloque
# resource "aws_instance" "notifications" {
# }
>>>

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
# Pruebas de aceptación de la fase 1. Todas las lecturas de AWS se aíslan
# mediante mock_provider; no se requieren credenciales ni acceso de red.

mock_provider "aws" {
  alias = "tres_zonas"

  mock_data "aws_availability_zones" {
    defaults = {
      id       = "us-east-1"
      names    = ["us-east-1a", "us-east-1b", "us-east-1c"]
      zone_ids = ["use1-az1", "use1-az2", "use1-az3"]
    }
  }
}

mock_provider "aws" {
  alias = "zonas_efectivas"

  mock_data "aws_availability_zones" {
    defaults = {
      id       = "us-east-1"
      names    = ["us-east-1a", "us-east-1c"]
      zone_ids = ["use1-az1", "use1-az3"]
    }
  }
}

mock_provider "aws" {
  alias = "zona_unica"

  mock_data "aws_availability_zones" {
    defaults = {
      id       = "us-east-1"
      names    = ["us-east-1a"]
      zone_ids = ["use1-az1"]
    }
  }
}

mock_provider "aws" {
  alias = "sin_zonas"

  mock_data "aws_availability_zones" {
    defaults = {
      id       = "us-east-1"
      names    = []
      zone_ids = []
    }
  }
}

variables {
  aws_region              = "us-east-1"
  environment             = "test"
  service_name            = "notifications"
  vpc_cidr                = "10.20.0.0/16"
  availability_zones      = ["us-east-1a", "us-east-1b"]
  availability_zone_count = 2
  alb_ingress_cidr_blocks = ["10.0.0.0/8"]
  ami_id                  = "ami-0123456789abcdef0"
  certificate_arn         = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
  tags = {
    Owner = "platform"
  }
}

run "descubre_al_menos_dos_zonas_utilizables" {
  command = plan

  module {
    source = "./modules/notifications"
  }

  providers = {
    aws = aws.tres_zonas
  }

  assert {
    condition = (
      length(data.aws_availability_zones.available.names) == 3 &&
      toset(data.aws_availability_zones.available.names) == toset([
        "us-east-1a",
        "us-east-1b",
        "us-east-1c"
      ])
    )
    error_message = "La fuente debe conservar las tres zonas disponibles que no requieren opt-in."
  }
}

run "filtra_zonas_no_disponibles_u_opt_in" {
  command = plan

  module {
    source = "./modules/notifications"
  }

  providers = {
    aws = aws.zonas_efectivas
  }

  # El doble representa la respuesta efectiva de EC2 después de aplicar
  # state=available y opt-in-status=opt-in-not-required.
  assert {
    condition = (
      length(data.aws_availability_zones.available.names) == 2 &&
      toset(data.aws_availability_zones.available.names) == toset([
        "us-east-1a",
        "us-east-1c"
      ])
    )
    error_message = "La fuente debe exponer únicamente las zonas estándar disponibles devueltas por el proveedor."
  }
}

run "detiene_el_plan_sin_dos_zonas_utilizables" {
  command = plan

  module {
    source = "./modules/notifications"
  }

  providers = {
    aws = aws.zona_unica
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

run "informa_fallos_de_autenticacion_de_aws" {
  command = plan

  module {
    source = "./modules/notifications"
  }

  providers = {
    aws = aws.sin_zonas
  }

  # mock_provider no permite inyectar un AuthFailure de EC2. Se fuerza una
  # respuesta sin capacidad utilizable para verificar que una lectura fallida
  # nunca se convierta en una lista vacía que habilite el aprovisionamiento.
  expect_failures = [
    data.aws_availability_zones.available
  ]
}

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {}

variables {
  aws_region              = "us-east-1"
  environment             = "test"
  service_name            = "notifications"
  vpc_cidr                = "10.20.0.0/16"
  availability_zone_count = 2
  availability_zones      = []
  private_subnet_newbits  = 4
  alb_ingress_cidr_blocks = ["10.0.0.0/8"]
  alb_listener_port       = 443
  application_port        = 8080
  ami_id                  = "ami-0123456789abcdef0"
  instance_type           = "t3.micro"
  instance_count          = 2
  root_volume_size_gib    = 20
  root_volume_type        = "gp3"
  tags = {
    Component = "notifications"
  }
}

run "crea_una_vpc_con_dns_habilitado" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_cidr = "10.20.0.0/16"
    tags = {
      Component = "notifications"
      Owner     = "platform"
    }
  }

  plan_options {
    target = [aws_vpc.notifications]
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.20.0.0/16"
    error_message = "La VPC debe planificarse con el CIDR solicitado."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support == true && aws_vpc.notifications.enable_dns_hostnames == true
    error_message = "La VPC debe habilitar DNS support y DNS hostnames."
  }

  assert {
    condition     = aws_vpc.notifications.tags["Component"] == "notifications" && aws_vpc.notifications.tags["Owner"] == "platform"
    error_message = "La VPC debe conservar las etiquetas solicitadas."
  }
}

run "rechaza_un_cidr_de_vpc_invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
  }

  plan_options {
    target = [aws_vpc.notifications]
  }

  expect_failures = [
    var.vpc_cidr
  ]
}

run "prepara_vpc_para_cambio_de_etiquetas" {
  command   = apply
  state_key = "vpc_tag_update"

  module {
    source = "../../modules/notifications"
  }

  variables {
    tags = {
      Revision = "uno"
    }
  }

  plan_options {
    target = [aws_vpc.notifications]
  }
}

run "no_reemplaza_la_vpc_al_cambiar_solo_etiquetas" {
  command   = plan
  state_key = "vpc_tag_update"

  module {
    source = "../../modules/notifications"
  }

  variables {
    tags = {
      Revision = "dos"
    }
  }

  plan_options {
    target = [aws_vpc.notifications]
  }

  assert {
    condition     = aws_vpc.notifications.tags["Revision"] == "dos"
    error_message = "El cambio de etiquetas debe quedar reflejado en el plan."
  }

  assert {
    condition     = aws_vpc.notifications.id != null && aws_vpc.notifications.id != ""
    error_message = "Una actualización en sitio conserva el identificador de la VPC; un reemplazo lo dejaría desconocido hasta aplicar."
  }
}

run "distribuye_subredes_privadas_entre_zonas" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    availability_zones      = []
    availability_zone_count = 2
    vpc_cidr                = "10.20.0.0/16"
    private_subnet_newbits  = 4
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      id           = "us-east-1"
      names        = ["us-east-1a", "us-east-1b"]
      zone_ids     = ["use1-az1", "use1-az2"]
      group_names  = ["us-east-1"]
    }
  }

  plan_options {
    target = [aws_subnet.private]
  }

  assert {
    condition     = length(aws_subnet.private) == 2
    error_message = "Deben planificarse dos subredes privadas."
  }

  assert {
    condition     = length(toset([for key, subnet in aws_subnet.private : subnet.availability_zone])) == 2
    error_message = "Las subredes deben quedar en zonas de disponibilidad distintas."
  }

  assert {
    condition     = length(toset([for key, subnet in aws_subnet.private : subnet.cidr_block])) == 2
    error_message = "Los bloques CIDR de las subredes no deben solaparse."
  }

  assert {
    condition     = alltrue([for key, subnet in aws_subnet.private : subnet.map_public_ip_on_launch == false])
    error_message = "Ninguna subred privada debe asignar IP pública automáticamente."
  }
}

run "detiene_el_plan_si_falta_una_zona" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    availability_zones      = []
    availability_zone_count = 2
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      id          = "us-east-1"
      names       = ["us-east-1a"]
      zone_ids    = ["use1-az1"]
      group_names = ["us-east-1"]
    }
  }

  plan_options {
    target = [aws_subnet.private]
  }

  expect_failures = [
    aws_subnet.private
  ]
}

run "rechaza_parametros_de_subneteo_invalidos" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    availability_zones      = []
    availability_zone_count = 2
    vpc_cidr                = "10.20.0.0/28"
    private_subnet_newbits  = 8
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      id          = "us-east-1"
      names       = ["us-east-1a", "us-east-1b"]
      zone_ids    = ["use1-az1", "use1-az2"]
      group_names = ["us-east-1"]
    }
  }

  plan_options {
    target = [aws_subnet.private]
  }

  expect_failures = [
    aws_subnet.private
  ]
}

run "permite_solo_https_desde_el_origen_autorizado" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    alb_ingress_cidr_blocks = ["10.0.0.0/8"]
    application_port        = 8080
  }

  plan_options {
    target = [aws_security_group.alb]
  }

  assert {
    condition     = length(aws_security_group.alb.ingress) == 1
    error_message = "El balanceador debe tener una única regla de ingreso."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.alb.ingress :
      rule.protocol == "tcp" &&
      rule.from_port == 443 &&
      rule.to_port == 443 &&
      contains(coalesce(rule.cidr_blocks, []), "10.0.0.0/8")
    ])
    error_message = "El ingreso del balanceador debe ser TCP 443 desde el origen autorizado."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.alb.ingress :
      !contains([22, 3389], rule.from_port) &&
      !contains([22, 3389], rule.to_port) &&
      !contains(coalesce(rule.cidr_blocks, []), "0.0.0.0/0")
    ])
    error_message = "El balanceador no debe exponer puertos administrativos ni apertura pública indiscriminada."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.alb.egress :
      rule.from_port == 8080 &&
      rule.to_port == 8080 &&
      contains(coalesce(rule.cidr_blocks, []), "10.20.0.0/16")
    ])
    error_message = "La salida del balanceador debe limitarse al puerto de aplicación dentro de la VPC."
  }
}

run "rechaza_un_origen_publico_indiscriminado" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    alb_ingress_cidr_blocks = ["0.0.0.0/0"]
  }

  plan_options {
    target = [aws_security_group.alb]
  }

  expect_failures = [
    var.alb_ingress_cidr_blocks
  ]
}

run "permite_el_puerto_de_aplicacion_solo_desde_el_balanceador" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    application_port = 8080
  }

  override_resource {
    target = aws_vpc.notifications
    values = {
      id = "vpc-0123456789abcdef0"
    }
  }

  override_resource {
    target = aws_security_group.alb
    values = {
      id = "sg-0alb1234567890abc"
    }
  }

  plan_options {
    target = [aws_security_group.service]
  }

  assert {
    condition     = length(aws_security_group.service.ingress) == 1
    error_message = "El grupo del servicio debe tener una única regla de ingreso."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.service.ingress :
      rule.protocol == "tcp" &&
      rule.from_port == 8080 &&
      rule.to_port == 8080 &&
      contains(coalesce(rule.security_groups, []), "sg-0alb1234567890abc")
    ])
    error_message = "El único ingreso debe ser el puerto de aplicación originado en el grupo del balanceador."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.service.ingress :
      try(length(rule.cidr_blocks), 0) == 0 &&
      try(length(rule.ipv6_cidr_blocks), 0) == 0 &&
      !contains([22, 3389], rule.from_port) &&
      !contains([22, 3389], rule.to_port)
    ])
    error_message = "El servicio no debe abrir SSH, RDP ni rangos CIDR públicos."
  }

  assert {
    condition = alltrue([
      for rule in aws_security_group.service.egress :
      contains(coalesce(rule.cidr_blocks, []), "10.20.0.0/16") &&
      !contains(coalesce(rule.cidr_blocks, []), "0.0.0.0/0")
    ])
    error_message = "La salida del servicio debe permanecer dentro de la VPC."
  }
}

run "rechaza_un_puerto_de_aplicacion_invalido" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    application_port = 70000
  }

  plan_options {
    target = [aws_security_group.service]
  }

  expect_failures = [
    var.application_port
  ]
}
>>>

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {
  mock_resource "aws_vpc" {
    values = {
      id = "vpc-0123456789abcdef0"
    }
  }

  mock_resource "aws_subnet" {
    values = {
      id = "subnet-0123456789abcdef0"
    }
  }

  mock_resource "aws_security_group" {
    values = {
      id = "sg-0123456789abcdef0"
    }
  }

  mock_resource "aws_instance" {
    values = {
      id  = "i-0123456789abcdef0"
      arn = "arn:aws:ec2:us-east-1:123456789012:instance/i-0123456789abcdef0"
    }
  }

  mock_data "aws_availability_zones" {
    values = {
      names    = ["us-east-1a", "us-east-1b"]
      zone_ids = ["use1-az1", "use1-az2"]
    }
  }
}

override_resource {
  target = aws_vpc.notifications
  values = {
    id = "vpc-0123456789abcdef0"
  }
}

override_resource {
  target = aws_subnet.private
  values = {
    id = "subnet-0123456789abcdef0"
  }
}

override_resource {
  target = aws_security_group.alb
  values = {
    id = "sg-0123456789abcdef0"
  }
}

variables {
  aws_region                      = "us-east-1"
  environment                     = "test"
  service_name                    = "notifications"
  vpc_cidr                        = "10.20.0.0/16"
  availability_zone_count         = 2
  availability_zones              = ["us-east-1a", "us-east-1b"]
  private_subnet_newbits          = 4
  alb_ingress_cidr_blocks         = ["10.0.0.0/8"]
  alb_listener_port               = 443
  application_port                = 8080
  ami_id                          = "ami-0123456789abcdef0"
  instance_type                   = "t3.micro"
  instance_count                  = 2
  root_volume_size_gib            = 20
  root_volume_type                = "gp3"
  health_check_path               = "/health"
  health_check_interval           = 30
  health_check_timeout            = 5
  health_check_healthy_threshold  = 2
  health_check_unhealthy_threshold = 2
  deregistration_delay            = 30
  alb_idle_timeout                = 60
  certificate_arn                 = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
  ssl_policy                      = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  tags = {
    Owner = "platform"
  }
}

run "crea_una_instancia_por_subred_privada" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition = (
      length(aws_subnet.private) == 2 &&
      length(aws_instance.notifications) == 2
    )
    error_message = "El plan debe crear exactamente una instancia por cada una de las dos subredes privadas."
  }

  assert {
    condition = alltrue([
      for instance in aws_instance.notifications :
      contains([for subnet in aws_subnet.private : subnet.id], instance.subnet_id)
    ])
    error_message = "Cada instancia debe quedar asociada a una subred privada del módulo."
  }

  assert {
    condition = alltrue([
      for instance in aws_instance.notifications :
      instance.ami == var.ami_id &&
      instance.instance_type == var.instance_type &&
      length(instance.vpc_security_group_ids) > 0 &&
      (instance.associate_public_ip_address == false || instance.associate_public_ip_address == null)
    ])
    error_message = "Las instancias deben usar la AMI y el tipo solicitados, tener grupo de seguridad y carecer de IP pública."
  }

  assert {
    condition = alltrue([
      for instance in aws_instance.notifications :
      alltrue([
        for key, value in var.tags :
        try(instance.tags[key], null) == value
      ])
    ])
    error_message = "Las etiquetas adicionales del ambiente deben propagarse a todas las instancias."
  }

  assert {
    condition     = aws_vpc.notifications.cidr_block == var.vpc_cidr
    error_message = "El cómputo debe planificarse dentro de la VPC configurada con el CIDR del ambiente."
  }
}

run "exige_imdsv2_y_cifrado_del_volumen_raiz" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition = alltrue([
      for instance in aws_instance.notifications :
      length(instance.metadata_options) > 0 &&
      instance.metadata_options[0].http_tokens == "required"
    ])
    error_message = "Todas las instancias deben exigir IMDSv2 mediante http_tokens = required."
  }

  assert {
    condition = alltrue([
      for instance in aws_instance.notifications :
      length(instance.root_block_device) > 0 &&
      instance.root_block_device[0].encrypted == true &&
      instance.root_block_device[0].volume_size == var.root_volume_size_gib
    ])
    error_message = "El volumen raíz debe estar cifrado y conservar el tamaño configurado para el ambiente."
  }
}

run "informa_una_ami_inexistente_computo_base" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition = (
      length(aws_instance.notifications) > 0 &&
      alltrue([
        for instance in aws_instance.notifications :
        instance.ami == var.ami_id
      ])
    )
    error_message = "La configuración base debe planificar cómputo con la AMI solicitada antes de evaluar el fallo del proveedor."
  }
}

run "informa_una_ami_inexistente" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    ami_id = "ami-inexistente"
  }

  expect_failures = [
    var.ami_id,
  ]
}

run "informa_capacidad_no_disponible_computo_base" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  assert {
    condition = (
      length(aws_instance.notifications) > 0 &&
      alltrue([
        for instance in aws_instance.notifications :
        instance.instance_type == var.instance_type
      ])
    )
    error_message = "La configuración base debe planificar cómputo con el tipo de instancia solicitado antes de evaluar el fallo de capacidad."
  }
}

run "informa_capacidad_no_disponible" {
  command = plan

  module {
    source = "../../modules/notifications"
  }

  variables {
    instance_type = "capacidad-no-disponible"
  }

  expect_failures = [
    var.instance_type,
  ]
}

// === ARCHIVO: modules/notifications/outputs.tf ===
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

// === ARCHIVO: .gitignore ===
# -----------------------------------------------------------------------------
# Terraform: estado, planes binarios y copias locales
# -----------------------------------------------------------------------------
*.tfstate
*.tfstate.*
*.tfstate.backup
terraform.tfstate.d/

*.tfplan
*.tfplan.*
tfplan
tfplan.*
plan.out
plan.binary

crash.log
crash.*.log

# -----------------------------------------------------------------------------
# Directorios de trabajo y configuración local del CLI
# -----------------------------------------------------------------------------
.terraform/
**/.terraform/
.terraform.d/
.terraformrc
terraform.rc

# -----------------------------------------------------------------------------
# Archivos de override: son experimentos locales por definición
# -----------------------------------------------------------------------------
override.tf
override.tf.json
*_override.tf
*_override.tf.json

# -----------------------------------------------------------------------------
# Valores sensibles o estrictamente locales
#
# Los tfvars por ambiente SÍ se versionan. Solo se excluyen las variantes
# automáticas, locales o explícitamente marcadas como secretas.
# -----------------------------------------------------------------------------
*.auto.tfvars
*.auto.tfvars.json
*.local.tfvars
*.local.tfvars.json
*.secret.tfvars
*.secret.tfvars.json
secrets.tfvars
secrets.tfvars.json
local.tfvars
local.tfvars.json

# Se permiten plantillas sin valores reales y los tfvars de cada ambiente.
!*.example
!*.tfvars.example
!environments/*/terraform.tfvars
!environments/*/*.tfvars.example

# Credenciales, claves privadas y variables de entorno locales.
.env
.env.*
!.env.example
*.pem
*.key
credentials
credentials.json

# -----------------------------------------------------------------------------
# Artefactos locales de validación y análisis
# -----------------------------------------------------------------------------
.terraform-test/
**/.terraform-test/
.checkov/
.trivy/
coverage/
*.sarif

# -----------------------------------------------------------------------------
# Sistema operativo y editores
# -----------------------------------------------------------------------------
.DS_Store
Thumbs.db
Desktop.ini
.idea/
.vscode/
*.swp
*.swo
*~

// === ARCHIVO: .terraform-version ===
1.9.8

// === ARCHIVO: environments/dev/terraform.tfvars ===
aws_region   = "us-east-1"
environment  = "dev"
service_name = "notifications"

vpc_cidr              = "10.20.0.0/16"
availability_zone_count = 2
availability_zones      = []
private_subnet_newbits  = 4

alb_ingress_cidr_blocks = ["10.20.0.0/16"]
alb_listener_port       = 443
application_port        = 8080

# Sustituir esta AMI de ejemplo por una imagen aprobada para la cuenta de desarrollo.
ami_id              = "ami-0123456789abcdef0"
instance_type       = "t3.small"
instance_count      = 2
root_volume_size_gib = 20
root_volume_type    = "gp3"

health_check_path               = "/health"
health_check_interval           = 30
health_check_timeout            = 5
health_check_healthy_threshold  = 2
health_check_unhealthy_threshold = 3
deregistration_delay            = 30
alb_idle_timeout                = 60

# Sustituir la cuenta y el identificador por los del certificado ACM real.
certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/00000000-0000-0000-0000-000000000000"
ssl_policy      = "ELBSecurityPolicy-TLS13-1-2-2021-06"

tags = {
  Owner              = "platform-team"
  CostCenter         = "CC-1020"
  DataClassification = "internal"
  Purpose            = "notifications-development"
}

// === ARCHIVO: environments/prod/terraform.tfvars ===
aws_region   = "us-east-1"
environment  = "prod"
service_name = "notifications"

vpc_cidr              = "10.40.0.0/16"
availability_zone_count = 3
availability_zones      = ["us-east-1a", "us-east-1b", "us-east-1c"]
private_subnet_newbits  = 4

alb_ingress_cidr_blocks = ["10.40.0.0/16"]
alb_listener_port       = 443
application_port        = 8080

# Sustituir esta AMI de ejemplo por una imagen aprobada para la cuenta de producción.
ami_id              = "ami-0fedcba9876543210"
instance_type       = "m6i.large"
instance_count      = 3
root_volume_size_gib = 50
root_volume_type    = "gp3"

health_check_path               = "/health"
health_check_interval           = 15
health_check_timeout            = 5
health_check_healthy_threshold  = 2
health_check_unhealthy_threshold = 3
deregistration_delay            = 60
alb_idle_timeout                = 120

# Sustituir la cuenta y el identificador por los del certificado ACM real.
certificate_arn = "arn:aws:acm:us-east-1:210987654321:certificate/11111111-2222-3333-4444-555555555555"
ssl_policy      = "ELBSecurityPolicy-TLS13-1-2-2021-06"

tags = {
  Owner              = "platform-team"
  CostCenter         = "CC-2040"
  DataClassification = "confidential"
  Purpose            = "notifications-production"
}

// === ARCHIVO: main.tf ===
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

// === ARCHIVO: outputs.tf ===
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
```
