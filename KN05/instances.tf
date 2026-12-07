
resource "aws_instance" "web" {
  ami                    = "YOUR_UBUNTU_26_04_AMI_ID"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.kn04.id
  private_ip             = "172.31.104.70"
  vpc_security_group_ids = [aws_security_group.web.id]

user_data = file("${path.module}/cloud-init-basis.yaml")

  tags = {
    Name = "Web-D"
  }
}

resource "aws_instance" "intern" {
  ami                    = "YOUR_UBUNTU_26_04_AMI_ID"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.kn04.id
  private_ip             = "172.31.104.80"
  vpc_security_group_ids = [aws_security_group.intern.id]

user_data = file("${path.module}/cloud-init-basis.yaml")

  tags = {
    Name = "Intern-D"
  }
}

resource "aws_eip" "web" {
  instance = aws_instance.web.id

  tags = {
    Name = "IP-Web-D"
  }
}
