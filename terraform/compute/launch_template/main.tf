resource "aws_launch_template" "lt" {
  image_id               = var.ami-id
  name_prefix            = "${var.env_name}-launch-template"
  instance_type          = var.instance_type
  key_name               = var.key_pair_name
  vpc_security_group_ids = [var.security_group_id]
  user_data              = base64encode(local.user_data_test)

  iam_instance_profile {
    name = var.iam_instance_profile_name
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.env_name}-asg"
    }
  }
}