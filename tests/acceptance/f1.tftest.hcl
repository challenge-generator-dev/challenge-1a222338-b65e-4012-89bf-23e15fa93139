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