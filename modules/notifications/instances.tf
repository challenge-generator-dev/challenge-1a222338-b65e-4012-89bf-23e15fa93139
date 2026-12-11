# No se interceptan las llamadas de aprovisionamiento: los errores del
# proveedor, como InvalidAMIID.NotFound o InsufficientInstanceCapacity,
# deben conservarse como diagnósticos en lugar de ocultarse.
# TODO(reto): implementa este bloque
# resource "aws_instance" "notifications" {
# }
>>>