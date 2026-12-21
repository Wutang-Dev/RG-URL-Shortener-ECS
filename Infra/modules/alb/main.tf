locals {
  name = var.tag_name

  target_groups = {
    api = {
      port = 8080
    }
    dashboard = {
      port = 8081
    }
  }
}
resource "aws_lb" "alb" {
  name                       = "${var.tag_name}-alb"
  internal                   = var.alb_internal
  load_balancer_type         = var.load_balancer_type
  security_groups            = [var.alb_security_group_id]
  subnets                    = var.public_subnet_ids
  enable_deletion_protection = var.enable_deletion_protection
  tags = {
    Name = "${var.tag_name}-alb"
  }
}
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type = "redirect"
    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  certificate_arn   = var.acm_certificate_arn
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app["dashboard"].arn
  }
}
resource "aws_lb_target_group" "app" {
  for_each = local.target_groups

  name        = "${local.name}-${each.key}-tg"
  port        = each.value.port
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = var.vpc_id

  health_check {
    path                = "/healthz"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 3
    unhealthy_threshold = 3
    matcher             = "200"
  }

  tags = {
    Name = "${local.name}-${each.key}-tg"
  }
}
resource "aws_lb_listener_rule" "dashboard" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 5

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app["dashboard"].arn
  }

  condition {
    path_pattern {
      values = [
        "/",
        "/summary",
        "/top",
        "/recent",
        "/url/*"
      ]
    }
  }
}
resource "aws_lb_listener_rule" "api" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 10
  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app["api"].arn
  }
  condition {
    path_pattern {
      values = ["/shorten", "/stats/*", "/healthz","/*"]


    }
  }
}