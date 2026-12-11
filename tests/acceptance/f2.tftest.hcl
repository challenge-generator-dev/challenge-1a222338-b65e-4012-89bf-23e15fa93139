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