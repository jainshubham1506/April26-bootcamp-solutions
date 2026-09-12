# Builds each image from the cloned app repo and pushes straight to Docker Hub —
# replaces the manual `docker build && docker push` steps.

resource "docker_registry_image" "backend" {
  name          = "jainshubham156/3tier-backend:latest"
  keep_remotely = true

  build {
    context    = "../backend"
    dockerfile = "Dockerfile"
  }
}

resource "docker_registry_image" "frontend" {
  name          = "jainshubham156/3tier-frontend:latest"
  keep_remotely = true

  build {
    context    = "../frontend"
    dockerfile = "Dockerfile"
    # uncomment/adjust if the frontend needs the backend URL baked in at build time
    # build_args = {
    #   REACT_APP_API_URL = "http://localhost:30080/api"
    # }
  }
}

output "backend_image" {
  value = docker_registry_image.backend.name
}

output "frontend_image" {
  value = docker_registry_image.frontend.name
}
