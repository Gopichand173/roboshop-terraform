variable "zone_id"{
  default = "Z014237036RGA1HY7RU5N"
}
variable "tools"{
  default = {
    vault = {
      instance_type = "t3.small"

    }
  }
}

variable "ami"{
  default = "ami-0cc4715cad51cd99b"
}

variable token{}