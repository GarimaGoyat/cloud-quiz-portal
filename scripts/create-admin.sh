#!/usr/bin/env bash
# Creates a faculty account in Cognito; requires AWS access.
# Usage: ./scripts/create-admin.sh <email> "<Full Name>"
# Cognito sends a temporary password for the user's first login.
set -euo pipefail


# Set this to the deployed stack's UserPoolId output.
POOL_ID="ap-south-1_wUiZWCl1R"

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <email> \"<Full Name>\""
  exit 1
fi

EMAIL="$1"
NAME="$2"

aws cognito-idp admin-create-user \
  --user-pool-id "$POOL_ID" \
  --username "$EMAIL" \
  --user-attributes Name=email,Value="$EMAIL" Name=email_verified,Value=true Name=name,Value="$NAME" \
  --desired-delivery-mediums EMAIL > /dev/null

aws cognito-idp admin-add-user-to-group \
  --user-pool-id "$POOL_ID" \
  --username "$EMAIL" \
  --group-name Admin

echo "Created admin $EMAIL. Cognito has emailed them a temporary password."
