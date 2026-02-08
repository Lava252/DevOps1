resource "aws_launch_template" "asg_lt" {
  name_prefix   = "reddit-lt"
  image_id      = var.ami_id
  instance_type = var.instance_type

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.sg_id]
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_autoscaling_group" "reddit_asg" {
  desired_capacity    = var.desired_capacity
  min_size            = var.min_size
  max_size            = var.max_size
  vpc_zone_identifier = var.private_subnet_ids

  launch_template {
    id = aws_launch_template.asg_lt.id
  }

  tag {
    key                 = "Name"
    value               = var.node_group_name
    propagate_at_launch = true
  }
}

resource "aws_lb" "reddit_alb" {
  name               = "reddit-alb"
  load_balancer_type = "application"
  subnets            = var.public_subnet_ids
  security_groups    = [var.sg_id]
}

resource "aws_lb_target_group" "reddit_tg" {
  name        = "reddit-tg"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "instance"

  health_check {
    path                = "/"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}

resource "aws_autoscaling_attachment" "asg_attachment" {
  autoscaling_group_name = aws_autoscaling_group.reddit_asg.name
  lb_target_group_arn    = aws_lb_target_group.reddit_tg.arn
}
resource "aws_lb_listener" "reddit_listener" {
  load_balancer_arn = aws_lb.reddit_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.reddit_tg.arn
  }
}

