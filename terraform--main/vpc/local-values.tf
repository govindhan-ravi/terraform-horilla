# ---------------------------------------------
# Local Values (Naming + Common Tags)
# ---------------------------------------------

locals {

  # Combined Name (Example: sap-dev)
  name = "${var.business_division}-${var.environment}"

  # Common Tags applied to all resources
  common_tags = {
    BusinessDivision = var.business_division
    Environment      = var.environment
    ManagedBy        = "Terraform"
  }
}