# Shared AWS location settings used by the provider and network module.
variable "region" {}
variable "ip_admin" {}
variable "vpc_cidr" {}
variable "public_subnets_cidr" {}
variable "private_subnets_cidr" {}

variable "rds_deletion_protection" {
  description = "Blocks deletion of the RDS database. Set to false and apply before running destroy."
  type        = bool
  default     = true
}
