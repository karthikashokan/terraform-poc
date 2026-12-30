variable "bucket_name" {
  type        = string
  description = "Globally unique S3 bucket name for artifacts"
}

variable "app_source_dir" {
  type        = string
  description = "Path to the Node.js application directory"
}

variable "user_data_content" {
  type        = string
  description = "Rendered user_data shell script content"
}
