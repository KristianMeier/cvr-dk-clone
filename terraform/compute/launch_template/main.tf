resource "aws_launch_template" "dev_node_lt" {
  image_id               = var.ami-id
  name_prefix            = "dev-node-lt"
  instance_type          = "t3.micro"
  key_name               = var.key_pair_name
  vpc_security_group_ids = [var.security_group_id]
  user_data              = base64encode(local.user_data_test)

  iam_instance_profile {
    name = var.iam_instance_profile_name
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "dev-node-asg"
    }
  }
}