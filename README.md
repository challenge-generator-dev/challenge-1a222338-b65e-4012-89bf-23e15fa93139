# Aprovisionamiento de infraestructura con Terraform para el servicio de notificaciones

El objetivo es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform. El servicio de notificaciones se ejecuta en AWS y requiere una configuración específica de red y computo para operar correctamente.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** AWS Provider hashicorp/aws 5.x
- **Version:** Terraform 1.9+

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración inicial de Terraform

**Objetivo:** Configurar el entorno de Terraform para trabajar con AWS y preparar el proyecto para el aprovisionamiento.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Entrega la configuración como código; no como una preparación manual del entorno.
- Fija la versión de Terraform y del proveedor AWS, parametriza la región y configura el backend de estado con bloqueo.
- Implementa la pieza data.aws_availability_zones.available y demuestra mediante su prueba que una región sin capacidad suficiente detiene el plan.

**Entregable:** Configuración raíz de Terraform versionada, con versiones fijadas, proveedor AWS, estado remoto y descubrimiento validado de zonas disponibles.

<details>
<summary>Pistas de conocimiento</summary>

- Uso de variables en Terraform
- Autenticación con proveedores de nube

</details>

### Fase 2: Aprovisionamiento de la red

**Objetivo:** Crear la configuración de red necesaria para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- El entregable evaluable es la configuración de aws_vpc.notifications, aws_subnet.private, aws_security_group.alb y aws_security_group.service, no una ejecución manual de apply.
- Demuestra con pruebas de plan que la red se distribuye entre al menos dos zonas, no asigna IP pública a las subredes y restringe el ingreso.
- Incluye casos que rechacen CIDR inválidos, capacidad zonal insuficiente, exposición pública indiscriminada y puertos fuera de rango.

**Entregable:** Código Terraform de red con VPC, subredes privadas distribuidas entre zonas y grupos de seguridad separados para balanceador y servicio.

<details>
<summary>Pistas de conocimiento</summary>

- Diseño de redes en AWS
- Uso de grupos de seguridad

</details>

### Fase 3: Aprovisionamiento del computo

**Objetivo:** Crear la configuración de computo necesaria para el servicio de notificaciones, incluyendo instancias EC2 y balanceadores de carga.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Entrega las cinco piezas de cómputo como configuración Terraform; una corrida aislada de apply sin sus pruebas no satisface la fase.
- Demuestra mediante planes con AWS simulado que cada instancia queda en una subred privada, sin IP pública, con IMDSv2 y volumen raíz cifrado.
- Valida el encadenamiento completo entre balanceador, listener, grupo de destino e instancias, además de los errores de AMI, capacidad, certificado y registro de destinos.

**Entregable:** Código Terraform de cómputo con instancias EC2 privadas, balanceador interno, grupo de destino, listener HTTPS y registro de instancias.

<details>
<summary>Pistas de conocimiento</summary>

- Selección de instancias EC2
- Configuración de balanceadores de carga

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y cómo se utiliza para aprovisionar infraestructura en AWS?
- **paraQueSirve**: ¿Para qué sirve aprovisionar la red y el computo con Terraform en el contexto del servicio de notificaciones?
- **comoSeUsa**: ¿Cómo se usa Terraform para definir y aplicar la configuración de red y computo?
- **erroresComunes**: ¿Cuáles son los errores comunes al aprovisionar infraestructura con Terraform y cómo se pueden evitar?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de la red y el computo con Terraform en términos de seguridad, rendimiento y costo?

## Criterios de Evaluacion

- Configuración inicial de Terraform realizada correctamente.
- Red aprovisionada con VPC, subredes y grupos de seguridad configurados adecuadamente.
- Computo aprovisionado con instancias EC2 y balanceadores de carga configurados adecuadamente.
- Identificación y manejo de errores comunes durante el aprovisionamiento.
- Decisiones de diseño justificadas en términos de seguridad, rendimiento y costo.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración inicial de Terraform | Descubrimiento y validación de capacidad regional | — | La configuración declara required_version, la versión del proveedor AWS, la región parametrizada y un backend remoto con bloqueo de estado.; No contiene credenciales AWS estáticas y supera la validación de formato y configuración de Terraform.; Un plan con proveedor AWS simulado descubre al menos dos zonas utilizables o falla con un diagnóstico explícito, sin crear recursos administrados. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de la red | Diseño de direccionamiento y servicios DNS de VPC | `modules/notifications/vpc.tf:aws_vpc.notifications` | El plan crea una VPC con DNS habilitado, al menos dos subredes privadas en zonas distintas y grupos de seguridad para balanceador y servicio.; Las subredes no asignan IP pública, el servicio no admite ingreso directo desde Internet y el balanceador solo admite HTTPS desde el origen autorizado.; Un segundo plan sin cambios no propone reemplazos y las entradas inválidas fallan antes de aprovisionar recursos. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red | Subneteo determinista y distribución multi-zona | `modules/notifications/private_subnets.tf:aws_subnet.private` | El plan crea una VPC con DNS habilitado, al menos dos subredes privadas en zonas distintas y grupos de seguridad para balanceador y servicio.; Las subredes no asignan IP pública, el servicio no admite ingreso directo desde Internet y el balanceador solo admite HTTPS desde el origen autorizado.; Un segundo plan sin cambios no propone reemplazos y las entradas inválidas fallan antes de aprovisionar recursos. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red | Restricción de ingreso HTTPS al balanceador | `modules/notifications/alb_security_group.tf:aws_security_group.alb` | El plan crea una VPC con DNS habilitado, al menos dos subredes privadas en zonas distintas y grupos de seguridad para balanceador y servicio.; Las subredes no asignan IP pública, el servicio no admite ingreso directo desde Internet y el balanceador solo admite HTTPS desde el origen autorizado.; Un segundo plan sin cambios no propone reemplazos y las entradas inválidas fallan antes de aprovisionar recursos. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la red | Aislamiento del cómputo mediante grupos de seguridad encadenados | `modules/notifications/service_security_group.tf:aws_security_group.service` | El plan crea una VPC con DNS habilitado, al menos dos subredes privadas en zonas distintas y grupos de seguridad para balanceador y servicio.; Las subredes no asignan IP pública, el servicio no admite ingreso directo desde Internet y el balanceador solo admite HTTPS desde el origen autorizado.; Un segundo plan sin cambios no propone reemplazos y las entradas inválidas fallan antes de aprovisionar recursos. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Aprovisionamiento seguro de cómputo EC2 | `modules/notifications/instances.tf:aws_instance.notifications` | El plan crea una instancia por subred privada, un balanceador interno en al menos dos zonas, un grupo de destino, un listener HTTPS y un attachment por instancia.; Las instancias no reciben IP pública, exigen IMDSv2 y cifran el volumen raíz; el listener reenvía al grupo de destino por el puerto de aplicación.; Los fallos simulados de AMI, capacidad, subredes insuficientes, certificado o registro de destinos producen diagnósticos y nunca un resultado exitoso parcial. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Balanceo de carga interno y validación de capacidad | — | El plan crea una instancia por subred privada, un balanceador interno en al menos dos zonas, un grupo de destino, un listener HTTPS y un attachment por instancia.; Las instancias no reciben IP pública, exigen IMDSv2 y cifran el volumen raíz; el listener reenvía al grupo de destino por el puerto de aplicación.; Los fallos simulados de AMI, capacidad, subredes insuficientes, certificado o registro de destinos producen diagnósticos y nunca un resultado exitoso parcial. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Configuración de destinos y health checks | — | El plan crea una instancia por subred privada, un balanceador interno en al menos dos zonas, un grupo de destino, un listener HTTPS y un attachment por instancia.; Las instancias no reciben IP pública, exigen IMDSv2 y cifran el volumen raíz; el listener reenvía al grupo de destino por el puerto de aplicación.; Los fallos simulados de AMI, capacidad, subredes insuficientes, certificado o registro de destinos producen diagnósticos y nunca un resultado exitoso parcial. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Terminación TLS y enrutamiento del balanceador | — | El plan crea una instancia por subred privada, un balanceador interno en al menos dos zonas, un grupo de destino, un listener HTTPS y un attachment por instancia.; Las instancias no reciben IP pública, exigen IMDSv2 y cifran el volumen raíz; el listener reenvía al grupo de destino por el puerto de aplicación.; Los fallos simulados de AMI, capacidad, subredes insuficientes, certificado o registro de destinos producen diagnósticos y nunca un resultado exitoso parcial. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del computo | Registro consistente de destinos en el balanceador | — | El plan crea una instancia por subred privada, un balanceador interno en al menos dos zonas, un grupo de destino, un listener HTTPS y un attachment por instancia.; Las instancias no reciben IP pública, exigen IMDSv2 y cifran el volumen raíz; el listener reenvía al grupo de destino por el puerto de aplicación.; Los fallos simulados de AMI, capacidad, subredes insuficientes, certificado o registro de destinos producen diagnósticos y nunca un resultado exitoso parcial. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/notifications init -backend=false && terraform validate && terraform -chdir=modules/notifications validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
