
.PHONY: fmt validate security plan-dev

fmt:
	terraform fmt -recursive terraform/

validate:
	terraform -chdir=terraform/environments/dev init -backend=false
	terraform -chdir=terraform/environments/dev validate

security:
	checkov -d terraform --framework terraform
	tflint --recursive

plan-dev:
	terraform -chdir=terraform/environments/dev init
	terraform -chdir=terraform/environments/dev plan
