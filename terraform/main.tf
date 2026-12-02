resource "docker_network" "honeynet" {
  name   = "honeynet"
  driver = "bridge"
  ipam_config {
    subnet = var.subred_honeynet
  }
}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
}


resource "docker_container" "web" {
  name          = "senuelo-web"
  image         = docker_image.nginx.image_id
  read_only     = true
  security_opts = ["no-new-privileges:true"]
  capabilities {
    drop = ["ALL"]
    add  = ["CHOWN", "SETGID", "SETUID", "NET_BIND_SERVICE"]
  }
  tmpfs = {
    "/var/cache/nginx" = "rw,noexec,nosuid,size=16m"
    "/run"             = "rw,noexec,nosuid,size=4m"
    "/tmp"             = "rw,noexec,nosuid,size=16m"
  }

  networks_advanced {
    name = docker_network.honeynet.name
  }


  ports {
    internal = 80
    external = var.puerto_web
    ip       = var.ip_escucha
  }
}

resource "docker_image" "cowrie" {
  name = "cowrie/cowrie:latest"
}

resource "docker_container" "cowrie" {
  name          = "senuelo-ssh"
  image         = docker_image.cowrie.image_id
  restart       = "unless-stopped"
  memory        = 512
  read_only     = true
  security_opts = ["no-new-privileges:true"]

  capabilities {
    drop = ["ALL"]
  }


  networks_advanced {
    name = docker_network.honeynet.name
  }

  ports {
    internal = 2222
    external = var.puerto_ssh
    ip       = var.ip_escucha
  }

  volumes {
    host_path      = var.cowrie_logs_host
    container_path = var.cowrie_logs_contenedor
  }

  volumes {
    host_path      = var.cowrie_estado_host
    container_path = var.cowrie_estado_contenedor
  }
}











