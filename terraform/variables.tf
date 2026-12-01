variable "ip_escucha" {
  description = "IP de la VM en la red de pruebas. Los puertos publicados escuchan solo aquí."
  type        = string
  default     = "10.10.10.10"
}

variable "puerto_web" {
  description = "Puerto del host para la trampa web"
  type        = number
  default     = 8080
}

variable "subred_honeynet" {
  description = "Subred de la red Docker de las trampas"
  type        = string
  default     = "172.30.0.0/24"
}

variable "puerto_ssh" {
  description = "Puerto del host para la trampa SSH"
  type        = number
  default     = 2222
}

variable "cowrie_logs_host" {
  type    = string
  default = "/var/log/argus/cowrie"
}

variable "cowrie_logs_contenedor" {
  description = "Ruta de registros dentro de la imagen"
  type        = string
  default     = "/cowrie/cowrie-git/var/log/cowrie"
}

variable "cowrie_estado_host" {
  type    = string
  default = "/var/lib/argus/cowrie"
}

variable "cowrie_estado_contenedor" {
  description = "Ruta de estado dentro de la imagen"
  type        = string
  default     = "/cowrie/cowrie-git/var/lib/cowrie"
}
