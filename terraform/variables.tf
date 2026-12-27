
variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
  default     = "linux-practice-506609"
}

variable "region" {
  description = "Google Cloud region"
  type        = string
  default     = "us-central1"
}

variable "network_name" {
  description = "Name of the custom VPC network"
  type        = string
  default     = "devops-platform-vpc"
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
  default     = "devops-platform-subnet"
}

variable "subnet_cidr" {
  description = "IP range for the subnet"
  type        = string
  default     = "10.10.0.0/24"
}
