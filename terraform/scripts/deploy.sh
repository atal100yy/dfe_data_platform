# cd bootstrap/
#terraform init
# terraform apply -var-file=dev.tfvars
# Save outputs for backend configuration

#!/bin/bash
set -euo pipefail

ENVIRONMENT=${1:-dev}
ACTION=${2:-apply}

cd environments/${ENVIRONMENT}

case $ACTION in
  plan)
    terraform plan -var-file=terraform.tfvars -out=tfplan
    ;;
  apply)
    terraform apply -var-file=terraform.tfvars -auto-approve
    ;;
  destroy)
    terraform destroy -var-file=terraform.tfvars -auto-approve
    ;;
  *)
    echo "Usage: $0 <environment> <plan|apply|destroy>"
    exit 1
    ;;
esac