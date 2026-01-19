bash# Day 4: Bootstrap
cd bootstrap/
terraform init
terraform apply -var-file=dev.tfvars

# Days 5-8: Deploy infrastructure
cd ../environments/dev
terraform init \
  -backend-config="resource_group_name=rg-tfstate-dev" \
  -backend-config="storage_account_name=sttfstatedevxyz123" \
  -backend-config="container_name=tfstate"

terraform plan -var-file=terraform.tfvars -out=tfplan
terraform apply tfplan

# Outputs
terraform output