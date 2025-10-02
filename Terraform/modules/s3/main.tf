resource "aws_s3_bucket" "project" {
  bucket = var.bucket_name

  tags = {
    Name        = var.bucket_name
    Environment = "Production"
  }
}

resource "aws_s3_bucket_acl" "project" {
  bucket = aws_s3_bucket.project.id
  acl    = "private"
}