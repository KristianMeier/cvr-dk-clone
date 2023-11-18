resource "aws_key_pair" "key_pair" {
  key_name   = "key-pair-${var.shared_resource}"
  public_key = data.aws_ssm_parameter.public_key.value
}