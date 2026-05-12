resource "aws_instance" "amazon_linux_2023" {
  ami           = "ami-0a59ec92177ec3fad" // Amazon Linux 2023 kernel-6.1 AMI (Free tier eligible)
  instance_type = "c7i-flex.large" // 2 CPU,  x86_64 Architecture, 4 GiB Memory (Free tier eligible)

  key_name = "terraform-keypair" // Creado previamente en AWS

  vpc_security_group_ids = [aws_security_group.amazon_linux_sg.id]

  tags = {
    Name = "amazon-linux-2023"
  }

// Configuración del bloque de dispositivo raíz para usar gp3 con un tamaño de 15 GB
  root_block_device {
    volume_size = 15
    volume_type = "gp3"
  }
}


resource "aws_security_group" "amazon_linux_sg" {
  name = "amazon-linux-sg"

// Regla de entrada para permitir SSH (puerto 22) desde cualquier dirección IP
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

// Regla de entrada para permitir tráfico HTTP (puerto 8080) desde cualquier dirección IP
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

// Regla de salida para permitir todo el tráfico saliente
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}