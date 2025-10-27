output "welcome_message" {
  description = "Welcome message from the Spacelift demo"
  value       = "Hello from Spacelift GitOps! Your stack has been deployed successfully."
}

output "random_server_name" {
  description = "Randomly generated server name"
  value       = random_pet.server.id
}

output "environment" {
  description = "Current environment"
  value       = var.environment
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "deployment_timestamp" {
  description = "Timestamp of deployment"
  value       = timestamp()
}
