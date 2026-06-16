resource "aws_instance" "terraformDemo" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_terraform.id]

  tags = merge(
    var.common_tags,
    {
      Name = "terraform-demo"
      component = "demo"
    }
  )
}

/* project = "roboshop"
Environment = "dev"
Name = "terraform-demo"
component = "demo" */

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

  tags = merge(
    var.common_tags,
    {
      Name = "terraform-demo"
      component = "demo"
    }
  )
}