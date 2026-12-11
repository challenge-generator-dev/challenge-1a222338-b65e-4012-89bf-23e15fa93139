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