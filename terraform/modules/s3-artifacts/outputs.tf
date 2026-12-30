output "bucket_id" {
  value = aws_s3_bucket.this.id
}

output "bucket_arn" {
  value = aws_s3_bucket.this.arn
}

output "app_key" {
  value = aws_s3_object.app_bundle.key
}

output "app_etag" {
  value = aws_s3_object.app_bundle.etag
}

output "user_data_key" {
  value = aws_s3_object.user_data_script.key
}

output "user_data_etag" {
  value = aws_s3_object.user_data_script.etag
}
