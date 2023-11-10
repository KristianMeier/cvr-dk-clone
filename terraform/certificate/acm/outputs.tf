output "cert" {
  value = aws_acm_certificate.cert
}

output "cert_validation" {
  value = aws_acm_certificate_validation.cert_validation
}