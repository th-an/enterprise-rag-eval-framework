variable "project" {
  description = "Project slug"
  type        = string
  default     = "enterprise-ai-assistant"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-1"
}

variable "db_username" {
  type      = string
  sensitive = true
}

variable "db_password" {
  type      = string
  sensitive = true
}
