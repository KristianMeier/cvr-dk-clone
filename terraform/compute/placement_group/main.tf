resource "aws_placement_group" "spread_pg" {
  name     = "${var.env_name}-spread-placement-group"
  strategy = "spread"
}