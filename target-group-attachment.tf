resource "aws_lb_target_group_attachment" "strapi" {
  target_group_arn = aws_lb_target_group.strapi.arn
  target_id        = aws_instance.strapi.id
  port             = 1337
}