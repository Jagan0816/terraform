resource "aws_instance" "terraformDemo" {
  ami                    = var.ami_id
  instance_type          = var.environment == "dev" ? "t3.micro" : "t3.small"
  vpc_security_group_ids = [aws_security_group.allow_terraform.id]

  tags = var.ec2_tags
}

resource "aws_security_group" "allow_terraform" {
  name        = var.sg_name
  description = "Allow TLS  inbound traffic and all outbound traffic"

  #outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #all traffic
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = var.sg_tags
}