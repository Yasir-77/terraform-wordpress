
# Wordpress Security Group

resource "aws_security_group" "Wordpress_sg" {
  name        = "Wordpress-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = "vpc-006365fe56ac60b52"


    ingress {
    description = "HTTP"        
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }
    ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
      
}

# AWS EC2 Instance 

resource "aws_instance" "Wordpress" {
  ami           = var.ami
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.Wordpress_sg.id] 
  user_data = file("${path.module}/user_data.tpl")
  

  tags = {
    Name = "Terraform-wordpress"
  }
}
