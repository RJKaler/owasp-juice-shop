#!/bin/bash -e

#shellcheck disable=all

#None of this will work without Docker. If ya don't know what docker is, you probably shouldn't be running this. 

# Remove old container if it exists
docker rm -f juice-shop 2>/dev/null || echo 'container not running...'  
docker rmi bkimminich/juice-shop 2>/dev/null 

# Pull latest image
docker pull bkimminich/juice-shop

# Run container
docker run -d  --name juice-shop  -p 127.0.0.1:3000:3000 \
bkimminich/juice-shop

#echo "[*] Waiting for Juice Shop to become ready..."

echo "Waiting for response via curl..."
# Wait until HTTP 200
until curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1:3000 | grep -q 200; do
    sleep 1
done

echo "Juice Shop ready at http://127.0.0.1:3000..."

#NOTE This won't work if you don't have chrome. Try another browser 
google-chrome http://127.0.0.1:3000






