#!/bin/bash
set -eu

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
source $SCRIPT_DIR/config.sh

IPv4=$(curl https://checkipv4.dedyn.io --silent)
IPv6=$(curl https://checkipv6.dedyn.io --silent)

SERVER=$(dig +short "$DOMAIN" NS | head -n 1)

CURRENT_IPv4=$(dig +short "$SUB.$DOMAIN" A @$SERVER | head -n 1)
CURRENT_IPv6=$(dig +short "$SUB.$DOMAIN" AAAA @$SERVER  | head -n 1)

echo "Detected IPs: $IPv4 $IPv6"
echo "Current records: $CURRENT_IPv4 $CURRENT_IPv6"

if [ "$CURRENT_IPv4$CURRENT_IPv6" = "$IPv4$IPv6" ]; then
	echo "records are up to date!"
	exit
fi


curl -X PUT https://desec.io/api/v1/domains/${DOMAIN}/rrsets/ \
    --header "Authorization: Token ${TOKEN}" \
    --header "Content-Type: application/json" --data @- <<EOF
    [
      {"subname": "${SUB}", "type": "A", "ttl": 3600, "records": ["${IPv4}"]},
      {"subname": "${SUB}", "type": "AAAA", "ttl": 3600, "records": ["${IPv6}"]}
    ]
EOF
