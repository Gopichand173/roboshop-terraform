resource "aws_instance" "web" {
  for_each      = each.value
  ami           = var.ami
  instance_type = each.value["instance_type"]


  tags = {
    Name = "${var.name}-${var.env}"
  }
}