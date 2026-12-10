provider "aws" {}

variable "ami"{
  default = "ami-0eec78ea4cbaaf5bd"
}
variable "instance_type"{
  default = "t3.small"
}
resource "aws_instance" "web" {
  ami           = var.ami
  instance_type = var.instance_type


  tags = {
    Name = "web"
  }
}