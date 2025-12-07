# All variables as it would be defined in the .tfvars file.

container_cpu    = 1
container_memory = 1.5
tags = {
  Environment = "dev"
  Project     = "myapp"
  ManagedBy   = "terraform"
  CostCenter  = "engineering"
}
