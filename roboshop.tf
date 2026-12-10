provider "aws" {}

variable "ami"{
  default = "ami-0eec78ea4cbaaf5bd"
}
variable "instance_type"{
  default = "t3.small"
}

variable "instances"{
  default = ["frontend", "mongodb", "catalogue", "redis", "user", "cart", "mysql", "shipping", "rabbitmq", "payment"]
}
resource "aws_instance" "web" {
  count = length(var.instances)
  ami           = var.ami
  instance_type = var.instance_type


  tags = {
    Name = var.instances[count.index]
  }
}