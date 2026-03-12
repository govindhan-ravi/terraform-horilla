# ---------------------------------------------
# Global / Generic Variables
# ---------------------------------------------

variable "aws_region" {
  description = "AWS Region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (dev, prod, uat)"
  type        = string
  default     = "dev"
}

variable "business_division" {
  description = "Business division name"
  type        = string
  default     = "sap"
}