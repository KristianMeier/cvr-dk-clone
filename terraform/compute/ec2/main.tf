resource "aws_instance" "dev_instance" {
  launch_template {
    id = var.launch_template_id
  }

  tags = {
    Name = "dev-instance"
  }
}

resource "aws_eip" "eip" {
  instance = aws_instance.dev_instance.id

  tags = {
    Name = "dev-instance-eip"
  }
}