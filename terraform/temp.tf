resource "aws_cloudfront_distribution" "CloudFrontDistribution" {
  origin {
    domain_name = "krille-unikt-navn-hihi.s3.eu-north-1.amazonaws.com"
    origin_id   = "krille-unikt-navn-hihi.s3.eu-north-1.amazonaws.com"

    origin_path = ""
    s3_origin_config {
      origin_access_identity = ""
    }
  }
  default_cache_behavior {
    allowed_methods = [
      "HEAD",
      "GET"
    ]
    compress               = true
    smooth_streaming       = false
    target_origin_id       = "krille-unikt-navn-hihi.s3.eu-north-1.amazonaws.com"
    viewer_protocol_policy = "allow-all"
    cached_methods = [
      "HEAD",
      "GET"
    ]
  }
  comment     = ""
  price_class = "PriceClass_All"
  enabled     = true
  viewer_certificate {
    cloudfront_default_certificate = true
    minimum_protocol_version       = "TLSv1"
    ssl_support_method             = "vip"
  }
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  http_version    = "http2"
  is_ipv6_enabled = true
}
