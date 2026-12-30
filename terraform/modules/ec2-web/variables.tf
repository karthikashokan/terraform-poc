variable "environment" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "artifacts_bucket_id" {
  type = string
}

variable "artifacts_bucket_arn" {
  type = string
}

variable "user_data_key" {
  type = string
}

variable "user_data_etag" {
  type = string
}

variable "app_etag" {
  type = string
}
