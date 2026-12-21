data "aws_security_group" "allow-all" {
  name = "allow-all"
}

data "vault_generic_secret" "ssh-creds" {
  path = "roboshop-infra/ssh"
}

# data "aws_ssm_parameter" "private_subnet_ids" {
#   name = "/roboshop/dev/private_subnet_ids"
# }