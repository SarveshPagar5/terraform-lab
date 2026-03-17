terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

provider "docker" {}

module "nginx" {
  source = "./modules/nginx_container"

  for_each = {
    for c in var.container_config : c.name => c
  }

  container_name = each.value.name
  container_port = each.value.port
  image_name     = "nginx:latest"
}
