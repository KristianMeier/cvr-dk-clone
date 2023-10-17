# Install

- npn i and api and frontend folder

# Run

LAMBDA_ENDPOINT=https://1emnh0zee1.execute-api.eu-north-1.amazonaws.com/test/ CLOUDFRONT_ENDPOINT=https://dkxdco2sxpp8z.cloudfront.net/ docker-compose up

# Docker commands

docker rmi $(docker images -q) -f
docker system prune
docker ps -a
ENV=dev docker-compose up
docker-compose down --rmi all -v

# Get into Docker container

docker exec -it <container-id> bash

# React App Dev

- localhost

# API Dev

- localhost/4000/

# Public React App

- http://13.50.161.253/

# Public Node.js API:

- http://13.50.161.253:4000/
