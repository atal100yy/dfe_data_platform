#!/bin/bash
set -euo pipefail

ENVIRONMENT=${1:-dev}

echo "Initializing $ENVIRONMENT environment..."

# 1. Bootstrap state storage (if not already done)
if [ ! -d "bootstrap/.terraform" ]; then
  echo "Bootstrapping Terraform state storage..."
  cd bootstrap/
  terraform init
  terraform apply -var-file=${ENVIRONMENT}.tfvars -auto-approve
  cd ..
fi

# 2. Initialize environment
cd environments/${ENVIRONMENT}

# Get backend config from bootstrap
STORAGE_ACCOUNT=$(cd ../../bootstrap && terraform output -raw storage_account_name)
RG_NAME=$(cd ../../bootstrap && terraform output -raw resource_group_name)
CONTAINER_NAME=$(cd ../../bootstrap && terraform output -raw container_name)

# Update backend.tf
cat > backend.tf <<EOF
terraform {
  backend "azurerm" {
    resource_group_name  = "$RG_NAME"
    storage_account_name = "$STORAGE_ACCOUNT"
    container_name       = "$CONTAINER_NAME"
    key                  = "$ENVIRONMENT/posit-connect.tfstate"
  }
}
EOF

terraform init

echo "✅ $ENVIRONMENT environment initialized"