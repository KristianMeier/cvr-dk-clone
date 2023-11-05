### 1. Install

- npm i (in ./frontend)
- npm i (in ./backend)

### 2. User_data

There are two values injected from terraform code to the user_data when it's provisioned:

- lambda_endpoint = "${module.api_gateway.api_url}/"
- cloudfront_endpoint = "https://${module.cloudfront_bucket.cloudfront_domain_name}/"

For that reason, when running it locally, it is necessary to add these manually, se seciton 3: "Run in Docker".

The development values for that are:

LAMBDA_ENDPOINT=https://1emnh0zee1.execute-api.eu-north-1.amazonaws.com/test/
LOUDFRONT_ENDPOINT=https://dkxdco2sxpp8z.cloudfront.net/

### 3. Run in Docker

LAMBDA_ENDPOINT=https://1emnh0zee1.execute-api.eu-north-1.amazonaws.com/test/ CLOUDFRONT_ENDPOINT=https://dkxdco2sxpp8z.cloudfront.net/ docker-compose up
