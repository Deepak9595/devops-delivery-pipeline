output "alb_dns_name" {
  value = aws_lb.app.dns_name
}

output "web_public_ips" {
  value = aws_instance.web[*].public_ip
}

output "db_endpoint" {
  value = aws_db_instance.postgres.address
}
