resource "aws_instance" "roboshop" {
  #count                  = 10
  count = length(var.instances)
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [
    aws_security_group.roboshop[count.index].id,
    aws_security_group.common.id
  ] # list
  #labels, metadata, info, etc
  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}" #interpolation
  }
}

resource "aws_security_group" "roboshop" {
  count = length(var.instances)
  name        = "${var.project}-${var.environment}-${var.instances[count.index]}"
  description = "Allow TLS  inbound traffic and all outbound traffic"

  #outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #all traffic
    cidr_blocks = var.cidr
  }

  tags = {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}"
  }

  #First it creates SG and then modify instance SG
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group" "common" {
  # count       = 10
  name        = "${var.project}-${var.environment}-common"
  description = "Allow TLS  inbound traffic and all outbound traffic"

  #outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #all traffic
    cidr_blocks = var.cidr
  }

  tags = {
    Name = "${var.project}-${var.environment}-common"
  }

  lifecycle {
    create_before_destroy = true
  }
}