data "aws_vpc" "default" {
  default = true
}

data "aws_caller_identity" "current" {}

locals {
  bucket_name = "${var.environment}-node-app-artifacts-${data.aws_caller_identity.current.account_id}"
  app_key     = "releases/app.zip"

  rendered_user_data = templatefile("${path.module}/templates/user_data.sh.tftpl", {
    bucket_name = local.bucket_name
    app_key     = local.app_key
    environment = var.environment
  })
}

module "s3_artifacts" {
  source = "./modules/s3-artifacts"

  bucket_name       = local.bucket_name
  app_source_dir    = "${path.module}/../app"
  user_data_content = local.rendered_user_data
}

module "ec2_web" {
  source = "./modules/ec2-web"

  environment          = var.environment
  instance_type        = var.instance_type
  vpc_id               = data.aws_vpc.default.id
  artifacts_bucket_id  = module.s3_artifacts.bucket_id
  artifacts_bucket_arn = module.s3_artifacts.bucket_arn
  user_data_key        = module.s3_artifacts.user_data_key
  user_data_etag       = module.s3_artifacts.user_data_etag
  app_etag             = module.s3_artifacts.app_etag
}
