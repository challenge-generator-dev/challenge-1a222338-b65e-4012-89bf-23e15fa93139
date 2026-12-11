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