output "bucket_name" {
  description = "Bucket the deploy workflow syncs site/ into."
  value       = aws_s3_bucket.site.id
}

output "distribution_id" {
  description = "CloudFront distribution to invalidate after a deploy."
  value       = aws_cloudfront_distribution.site.id
}

output "url" {
  description = "Where the site is served."
  value       = "https://${local.domain}"
}
