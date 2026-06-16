variable "environment" {
  default = "prod"
  type = string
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
    condition     = contains(["t3.micro", "t3.small","t3.medium","t3.large"], var.instance_type)
    error_message = "Instance type should be either t3.micro or t3.small"
  }
}

variable "ec2_tags" {
  type = map(any)
  default = {
    Name       = "terraform-demo"
    Project    = "roboshop"
    Environemt = "dev"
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
  type    = list(any)
  default = ["0.0.0.0/0"]
}

variable "sg_tags" {
  type = map(any)
  default = {
    Name        = "allow_terraform"
    project     = "roboshop"
    Environment = "dev"
  }
}


