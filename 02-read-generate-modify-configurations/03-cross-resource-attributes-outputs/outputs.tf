output "public_ip" {
  value = "http://${aws_eip.eip.public_ip}"
}

output "security_group_id" {
  value = aws_security_group.web_sg.id
}