variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "iac-project"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "my_ip_cidr" {
  description = "Your public IP in CIDR form, used to allow SSH"
  type        = string
}

variable "public_key_path" {
  type    = string
  default = "~/.ssh/iac-project-key.pub"
}

variable "db_password" {
  description = "Set with the TF_VAR_db_password environment variable"
  type        = string
  sensitive   = true
}
