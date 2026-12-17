 instances = {
  frontend = {
    instance_type = "t3.small"
    disk_size = 30
  }
  mongodb = {
    instance_type = "t3.small"
    disk_size = 20
  }
  catalogue = {
    instance_type = "t3.small"
    disk_size = 30
  }
  redis = {
    instance_type = "t3.small"
    disk_size = 20

  }
  user = {
    instance_type = "t3.small"
    disk_size = 30
  }
  cart = {
    instance_type = "t3.small"
    disk_size = 30
  }
  mysql = {
    instance_type = "t3.small"
    disk_size = 20
  }
  shipping = {
    instance_type = "t3.small"
    disk_size = 30
  }
  rabbitmq = {
    instance_type = "t3.small"
    disk_size = 20
  }
  payment = {
    instance_type = "t3.small"
    disk_size = 30
  }
 }

env       = "dev"
ami       = "ami-0cc4715cad51cd99b"
zone_id   = "Z014237036RGA1HY7RU5N"
zone_name = "gdevops72.com"