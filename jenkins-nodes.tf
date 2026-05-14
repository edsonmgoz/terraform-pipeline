resource "aws_instance" "linux" {
  ami           = "ami-0b75f821522bcff85" // Debian 13 (HVM), SSD Volume Type (Free tier eligible)
  instance_type = "c7i-flex.large" // 2 CPU,  x86_64 Architecture, 4 GiB Memory (Free tier eligible)

  key_name      = "terraform-keypair" // Creado previamente en AWS

  vpc_security_group_ids = [aws_security_group.jenkins-nodes-sg.id]

  tags = {
    Name = "linux"
  }
}

resource "aws_instance" "windows" {
  ami           = "ami-0798c9ebaf695e14e" // Microsoft Windows Server 2025 Base (Free tier eligible)
  instance_type = "c7i-flex.large" // 2 CPU,  x86_64 Architecture, 4 GiB Memory (Free tier eligible)

  key_name = "terraform-keypair"

  vpc_security_group_ids = [aws_security_group.jenkins-nodes-sg.id]
  tags = {
    Name = "windows"
  }
}

resource "aws_security_group" "jenkins-nodes-sg" {
  name = "jenkins-nodes-sg"

  // Regla de entrada para permitir SSH (puerto 22) desde cualquier dirección IP (Para LINUX)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  // Para windows, regla de entrada para permitir RDP (puerto 3389) desde cualquier dirección IP
  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks     = ["0.0.0.0/0"]
  }
}

output "aws_instance_linux_public_ip" {
  value = aws_instance.linux.public_ip
}

output "aws_instance_windows_public_ip" {
  value = aws_instance.windows.public_ip
}