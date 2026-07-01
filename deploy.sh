#bin/bash

# Check if the first argument is empty
if [ -z "$1" ]; then
  echo "Error: You must provide a tenant name."
  echo "Usage: ./deploy.sh <tenant_name> <environment>"
  exit 1
fi

# Check if the second argument is empty
if [ -z "$2" ]; then
  echo "Error: You must provide an environment (e.g., Staging, Production)."
  echo "Usage: ./deploy.sh <tenant_name> <environment>"
  exit 1
fi


# Define our variables
TENANT_NAME=$1
ENVIRONMENT=$2

echo "Initializing deployment script..."
echo "Target Environment: $ENVIRONMENT"
echo "Provisioning new tenant space for: $TENANT_NAME"

SUBDIRS=("logs" "backups" "web_assets")

for DIR in "${SUBDIRS[@]}"; do
  mkdir -p /tmp/$TENANT_NAME/$DIR
  echo "-> created: /temp/$TENANT_NAME/$DIR"
done

if [ -z "$DB_SECRET"]; then
  echo  "warning: DB_SECRET environment variable is not set!"
else
  echo  "Database secret successfully retrieved from environment"
fi


LOG_FILE="/tmp/$TENANT_NAME/logs/deployment.log"

echo "Deployment for $TENANT_NAME completed at $(date)" >> $LOG_FILE
echo "Environment: $ENVIRONMENT" >> $LOG_FILE

echo "Setup complete. Check the logs at $LOG_FILE"
