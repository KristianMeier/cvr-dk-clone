resource "aws_key_pair" "key_pair" {
  key_name   = "${var.env_name}-key-pair"
  public_key = data.aws_ssm_parameter.public_key.value
}