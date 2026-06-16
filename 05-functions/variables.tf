variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
  description = "Joindevops RHEL 9 image"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "Instance type should be either t3.micro or t3.small"
  }
}

variable "common_tags" {
  default = {
    project = "roboshop"
    Environment = "dev"
  }

}

/* variable "ec2_tags" {
  type = map(any)
  default = {
    Name       = "terraform-demo"
  }
} */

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

/* variable "sg_tags" {
  type = map(any)
  default = {
    Name        = "allow_terraform"
  }
} */


