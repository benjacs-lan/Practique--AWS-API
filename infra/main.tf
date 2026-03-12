# Crear un security group
resource "aws_security_group" "api_sg" {
  name        = "api_security_group"
  description = "Security group for API"

  # Definimos puerto 80 para HTTP (web)
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Definimos pueerto 22 para SSH
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # Salida a internet
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Crear la instancia EC2
resource "aws_instance" "api_instance" {
  ami             = "ami-0c55b159cbfafe1f0"
  instance_type   = "t2.micro"
  security_groups = [aws_security_group.api_sg.id]

  tags = {
    Name = "DevOps-API-Project"
  }
}
