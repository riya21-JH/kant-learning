output "s3_bucket_name" {
  description = "name of the kant learning bucket"
  value       = aws_s3_bucket.website.id
}

output "cloudfront_distribution_id" {
  description = "id of the kant learning cloudfront distribution"
  value       = aws_cloudfront_distribution.website.id
}

output "cloudfront_domain_name" {
  description = "public domain name of the cloudfront distribution"
  value       = aws_cloudfront_distribution.website.domain_name
}