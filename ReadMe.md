### 1. Install

- npm i (in ./frontend)
- npm i (in ./backend)

### 3. Run in Docker

See Section 3 for explanation for this command:

LAMBDA_ENDPOINT=https://sqean3mfr7.execute-api.eu-north-1.amazonaws.com/test/ CLOUDFRONT_ENDPOINT=https://d2k8le1j0g99tn.cloudfront.net/ docker-compose up

### 3. User_data

There are two values injected from terraform code to the user_data when it's provisioned. For that reason, when running it locally with docker-compose, it is necessary to add these manually, se seciton 3: "Run in Docker".

The development values for that are:

LAMBDA_ENDPOINT=https://sqean3mfr7.execute-api.eu-north-1.amazonaws.com/test/
CLOUDFRONT_ENDPOINT=https://d2k8le1j0g99tn.cloudfront.net/
