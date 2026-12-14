module "tools"{
  source = "../modules/ec2"
  ami           = var.ami
  env           = null
  instance_type = each.value["instance_type"]
  name          = each.key
  zone_id       = var.zone_id
}

variable "tools"{
  default = {
    vault = {
      ami       = "ami-0eec78ea4cbaaf5bd"
    }
  }
}