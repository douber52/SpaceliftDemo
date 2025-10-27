terraform {
  required_version = ">= 1.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Generate a random pet name
resource "random_pet" "server" {
  length    = 2
  separator = "-"
}

# Create a simple null resource to demonstrate provisioning
resource "null_resource" "hello_world" {
  triggers = {
    timestamp = timestamp()
  }

  provisioner "local-exec" {
    command = "echo 'Hello from Spacelift GitOps Demo!'"
  }
}
