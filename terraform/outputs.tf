output "url_web" {
  description = "Dirección de la trampa web en la red de pruebas"
  value       = " https://${var.ip_escucha}:${var.puerto_web} "
}

output "conexion_ssh" {
  description = "Comando para probar la trampa SSH desde la red de pruebas"
  value       = "ssh -p ${var.puerto_ssh} root@${var.ip_escucha}"
}
