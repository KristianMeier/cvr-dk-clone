locals {
  github_token           = data.aws_ssm_parameter.github_token.value
  cloudfront_domain_name = var.cloudfront_domain_name
  gateway_api_url        = var.gateway_api_url

  user_data_app = <<-EOF
    #!/bin/bash
    # Export variables
    echo "export CLOUDFRONT_ENDPOINT=${local.cloudfront_domain_name}" >> /etc/profile.d/env.sh
    echo "expor t LAMBDA_ENDPOINT=${local.gateway_api_url}" >> /etc/profile.d/env.sh
    chmod +x /etc/profile.d/env.sh
    source /etc/profile.d/env.sh
    # Clone repository
    cd /home/ec2-user
    mkdir repo && cd repo
    chmod -R 777 .
    git clone https://${local.github_token}@github.com/KristianMeier/cvr-dockerized.git .
    # Run app with docker-compose
    ENV=prod docker-compose up
  EOF


  user_data_test = <<-EOT
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    echo "<h1><a href="${local.gateway_api_url}/">Test Endpoint</a></h1>" > /var/www/html/index.html
    EOT
}