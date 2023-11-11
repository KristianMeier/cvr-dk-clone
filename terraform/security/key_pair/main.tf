resource "aws_key_pair" "key_apir" {
  key_name   = "dev_key_pair"
  public_key = data.aws_ssm_parameter.public_key
  
}