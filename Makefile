dev-init:
	git pull
	rm -f .terraform/terraform.tfstate
	terraform init -backend-config=environments/dev/state.tfvars

dev-plan: dev-init
	terraform plan -var-file=./environments/dev/main.tfvars

dev-apply: dev-init
	terraform apply -var-file=./environments/dev/main.tfvars -auto-approve -var token=$(token)

dev-destroy: dev-init
	terraform destroy -var-file=./environments/dev/main.tfvars -auto-approve -var token=$(token)

prod-init:
	git pull
	rm -f .terraform/terraform.tfstate
	terraform init -backend-config=environments/prod/state.tfvars

prod-plan: prod-init
	terraform plan -var-file=./environments/prod/main.tfvars

prod-apply: prod-init
	terraform apply -var-file=./environments/prod/main.tfvars -auto-approve -var token=$(token)

prod-destroy: prod-init
	terraform destroy -var-file=./environments/prod/main.tfvars -auto-approve -var token=$(token)

tools-infra:
	git pull
	cd tools ; rm -f .terraform/terraform.tfstate ; terraform init ; terraform apply -auto-approve
