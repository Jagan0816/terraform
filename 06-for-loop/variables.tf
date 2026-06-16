variable "environment" {
  default = "prod"
  type    = string
}

variable "project" {
  default = "roboshop"
  type    = string
}

variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
  description = "Joindevops RHEL 9 image"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"

  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t3.large"], var.instance_type)
    error_message = "Instance type should be either t3.micro or t3.small"
  }
}

variable "sg_name" {
  type    = string
  default = "allow_terraform"
}

variable "port" {
  default = 0
  type    = number
}

variable "cidr" {
  type    = list
  default = ["0.0.0.0/0"]
}

variable "instances" {
  type = map
  default = {
    mongodb = {
      "instance_type" = "t3.micro"
    },
    redis = {
      "instance_type" = "t3.micro"
    }
  }
}

variable "zone_id" {
  default = "Z06893813KBQOA69VT6MI"
  type = string
}

variable "domain_name"{
  default = "jagandevops.online"
  type = string
}

