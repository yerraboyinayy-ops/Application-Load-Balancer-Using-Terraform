resource "aws_instance" "my_instance" {
    ami = "ami-04b70fa74e45c3917"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.subnet1.id
    associate_public_ip_address = true
    security_groups = [aws_security_group.web_sg.id]
    user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              echo "<h1>Hello from Instance 1</h1>" > /var/www/html/index.html
              systemctl start apache2
              EOF

  tags = {
    Name = "Web-Server-1"
  }
}

resource "aws_instance" "my_instance2"{
    ami = "ami-04b70fa74e45c3917"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.subnet2.id
    associate_public_ip_address = true
    security_groups = [aws_security_group.web_sg.id]
    user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              echo "<h1>Hello from Instance 2</h1>" > /var/www/html/index.html
              systemctl start apache2
              EOF

  tags = {
    Name = "Web-Server-2"
  }
}