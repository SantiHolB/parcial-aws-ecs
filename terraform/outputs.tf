output "app_url" {
  value = "http://${aws_lb.main.dns_name}"
}

output "alb_dns_name" {
  description = "Este es el valor al que apuntaría un CNAME del dominio externo"
  value       = aws_lb.main.dns_name
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

output "pipeline_name" {
  value = aws_codepipeline.main.name
}

output "github_connection_arn" {
  value = local.connection_arn
}
