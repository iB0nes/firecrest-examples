#!/bin/bash
# -----------------------------------------------------------------------------
# Check token expiry date
check_current_token() {
    if [ "$1" == "" ]; then
        echo "";
    else
        local jwt_payload=$(echo "$1" | cut -d '.' -f2)
        local jwt_exp=$(echo "$jwt_payload" | base64 --decode 2>/dev/null | jq -r '.exp')
        # Check the expiry date is earlier thant 10 seconds ago
        local now=$(date +%s)
        local date_limit=$((now - 10))
        if [ "$jwt_exp" -gt "$date_limit" ]; then
            # Token is valid
            echo "$1"
        else
            # Token is expired
            echo ""
        fi
    fi
}
# -----------------------------------------------------------------------------
# If current token is provided as argument, and it is not expired, then return it as valid token
current_valid_token=$(check_current_token "$1")
if [[ "$current_valid_token" != "" ]]; then
    echo $current_valid_token
    exit 0
fi
# -----------------------------------------------------------------------------
# Current token not provided or expired, get a new one
response=$(curl -s --request POST \
--url "$TOKEN_URI" \
--header "content-type: application/x-www-form-urlencoded" \
--data "grant_type=client_credentials" \
--data "client_id=$CLIENT_ID" \
--data "client_secret=$CLIENT_SECRET")
# Return the JWT token
echo $response | jq -r '.access_token'