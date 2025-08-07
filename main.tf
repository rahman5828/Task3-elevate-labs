terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "custom_nginx" {
  name         = "nginx:1.25"
  keep_locally = false
}

resource "docker_container" "web_app" {
  name  = "unique-nginx-container-${substr(uuid(), 0, 6)}"
  image = docker_image.custom_nginx.name
  restart = "unless-stopped"

  ports {
    internal = 80
    external = 8088
  }

  env = [
    "NGINX_HOST=localhost",
    "NGINX_PORT=8088"
  ]
}
