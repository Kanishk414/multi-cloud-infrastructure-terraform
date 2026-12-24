output "ipadd" {
  value = aws_instance.myserver.public_ip
}

output "url" {
  value = "http://${aws_instance.myserver.public_ip}"
}