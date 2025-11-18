#!/bin/bash

UA="pleasenoban"
#!/bin/sh

UA="pleasenoban"
FETCH=100

 






 
#ISC_URL="https://isc.sans.edu/api/recentdomains/2025-11-07/0/$FETCH?json"


ISC_URL="https://isc.sans.edu/api/recentdomains/2025-11-18/0/$FETCH?json"


curl -s "$ISC_URL"

echo " "
#echo "Updating reputation.list on:" $CURRENT_DATE
echo "Getting yesterdays list:" $YESTERDAY 
echo " "

echo "-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~"
curl $ISC_URL | jq -c -r '.[]|select(.type="unknown") | "\(.ip),1,70"' | grep -v null >> reputation.list # >> to append not override



echo " "
echo "Last 10 lines of reputation.list:"
echo " "
tail reputation.list
echo " "FETCH=100

ISC_URL="https://isc.sans.edu/api/recentdomains/2025-11-07/0/$FETCH?json"

curl -A "$UA" -s "$ISC_URL"





























































































































































