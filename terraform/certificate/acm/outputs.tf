output "cert" {
  value = aws_acm_certificate.cert
}

output "dvo" {
  value = aws_acm_certificate.cert.domain_validation_options
}

output "cert_validation" {
  value = aws_acm_certificate_validation.cert_validation
}