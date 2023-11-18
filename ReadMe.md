### 1. Install

- `npm i` (in ./frontend)
- `npm i` (in ./api)

### 2. Run in Docker

See Section 3 for explanation for this command:

`LAMBDA_ENDPOINT=https://sqean3mfr7.execute-api.eu-north-1.amazonaws.com/dev/ CLOUDFRONT_ENDPOINT=d3b56yv83obhg9.cloudfront.net docker-compose up`

### 3. User_data

There are two values injected from terraform code to the `user_data` when it's provisioned. For that reason, when running it locally with `docker-compose`, it is necessary to add these manually, se seciton 2: `Run in Docker`.

### Terraform naming and structure

- Module settings and kept in the resource. F.eks. `validation_method = "DNS"` is not made into `validation_method = local.validation_method`. This is done for greater readability. This could change if project gets bigger. F.eks. getting moved to locals or variables.
- Naming of module is made to input variables
- Naming of resources have a `dev-resource`, `shared-resource` or `prod-resource` behind the name.
- Shared-resources are resources used both in `dev` and in `prod`. This is f.eks. `networking`
- Shared resources are in `main.tf`. Dev-only-resources are in `dev.tf` and prod-only-resources are en `prod.tf`. There is a TODO and refactoring into `./environments/development/main.tf` and `./environments/development/main.tf`
- Secrets are saved in `Systems Manager - Parameter Store`.
