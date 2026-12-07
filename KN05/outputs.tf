
output "web_elastic_ip" {
  value = aws_eip.web.public_ip
}

output "web_private_ip" {
  value = aws_instance.web.private_ip
}

output "intern_private_ip" {
  value = aws_instance.intern.private_ip
}
