data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

resource "aws_s3_bucket" "acme_website_bucket" {
  bucket = format("acme_website_bucket-%s-%s-an", data.aws_caller_identity.current.account_id, data.aws_region.current.region)
  bucket_namespace = "account_regional"
  force_destroy = true

  tags = {
    Name = "acme_website_bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_public_access_block" "acm_website_public_access_block" {
  bucket = aws_s3_bucket.acme_website_bucket.id
  
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
