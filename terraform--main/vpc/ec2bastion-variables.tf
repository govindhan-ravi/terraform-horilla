variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_keypair" {
  description = "Existing AWS key pair name"
  type        = string
  default     = "terraform-key"
}