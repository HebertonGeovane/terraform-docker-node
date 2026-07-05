terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.6"
    }
  }
}

provider "docker" {}

resource "docker_image" "app" {
  name = "iac-node-devops:latest"

  build {
    context = "."
  }
}

resource "docker_container" "app" {
  name  = "iac-node-devops"
  image = docker_image.app.image_id

  ports {
    internal = 3000
    external = 3000
  }
}