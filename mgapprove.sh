#!/bin/bash

for ((i=1; i<=20; i++)); do
  startTime=$(date +%s)
  endTime=$((startTime + 86400))

  echo "Sending request #$i with startTime: $startTime and endTime: $endTime"
  echo "userid"
  echo $USER_ID
  curl -sS \
    --request POST \
    --url https://ack.mygate.in/preapprove/v2/send \
    --compressed \
    --header 'accept: application/json' \
    --header 'accept-encoding: gzip' \
    --header 'access-key: $ACCESS_TOKEN' \
    --header 'app-client: N' \
    --header 'app-client-os-version: 34' \
    --header 'app-version: 5.0.2' \
    --header 'connection: Keep-Alive' \
    --header 'content-type: application/json; charset=UTF-8' \
    --header 'host: ack.mygate.in' \
    --header 'user-agent: okhttp/4.9.0' \
    --data "{
      \"userid\":\"$USER_ID\",
      \"flatid\":\"$FLAT_ID\",
      \"startTime\":\"${startTime}\",
      \"endTime\":\"${endTime}\",
      \"userTypeId\":\"1008\",
      \"gateMessageType\":\"2305\",
      \"isDeliveryDelegated\":\"0\",
      \"isMulti\":0
    }"

  sleep 1
done
