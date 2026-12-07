
# Find the existing default VPC
data "aws_vpc" "default" {
  default = true
}

# Create subnet for Gruppe D
resource "aws_subnet" "kn04" {
  vpc_id                  = data.aws_vpc.default.id
  cidr_block              = "172.31.104.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "Sub-KN04-D"
  }
}

# Security Group for Web Server
resource "aws_security_group" "web" {
  name   = "SG-Web-D"
  vpc_id = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "SG-Web-D"
  }
}

# Security Group for Internal Server
resource "aws_security_group" "intern" {
  name   = "SG-Intern-D"
  vpc_id = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.web.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "SG-Intern-D"
  }
}
