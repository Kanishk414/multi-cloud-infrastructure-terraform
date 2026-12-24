resource "aws_instance" "myserver" {
  ami                         = "ami-0c7632fb77f35db43"
  instance_type               = "t3.micro"
  associate_public_ip_address = true
  subnet_id                   = aws_subnet.public_subnet.id
  vpc_security_group_ids      = [aws_security_group.my-sg.id]

  user_data = <<-EOF
                #!/bin/bash
                sudo apt update -y 
                sudo apt install nginx -y 
                sudo systemctl start nginx 
                EOF

  tags = {
    Name = "terraformserver"
  }
}
