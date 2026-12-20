# Elastic IP for EC2
resource "aws_eip" "web" {
  domain   = "vpc"
  instance = aws_instance.web.id

  tags = {
    Name = "${var.environment}-project-03-web-eip"
  }
}