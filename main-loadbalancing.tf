resource "aws_lb" "my_lb" {
  name = "${var.name_prefix}-load-balancer"

  internal           = false
  load_balancer_type = "application"

  security_groups = [aws_security_group.my_security_groups["public"].id]
  subnets         = [for subnet in aws_subnet.my_public_subnets : subnet.id]

  enable_deletion_protection = true

  tags = {
    Name = "${var.name_prefix}-load-balancer"
  }
}

resource "aws_lb_target_group" "my_lb_target_group" {
  name = "${var.name_prefix}-lb-target-group"

  vpc_id = aws_vpc.my_vpc.id

  port     = var.lb_target_port
  protocol = var.lb_target_protocol

  health_check {
    interval = var.lb_tg_health_check_interval

    healthy_threshold   = var.lb_tg_healthy_threshold
    unhealthy_threshold = var.lb_tg_unhealthy_threshold
  }

  tags = {
    Name = "${var.name_prefix}-lb-target-group"
  }

}

resource "aws_lb_listener" "my_lb_listener" {
  load_balancer_arn = aws_lb.my_lb.arn

  port     = var.lb_listener_port
  protocol = var.lb_listener_protocol

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.my_lb_target_group.arn
  }
}