terraform {
  backend "s3" {}
}

data "terraform_remote_state" "platform" {
  backend = "s3"

  config = {
    bucket = "beejan-cob-terraform-state"
    key    = "platform/${var.env}/terraform.tfstate"
    region = "us-east-1"
  }
}

module "storage" {
  source = "git::https://github.com/Adedola52/Beejan-Infrastructure-IOC-.git//modules/storage?ref=main"

  s3_bucket            = var.s3_bucket
  glue_database        = var.glue_database
  crawler              = var.crawler
  athena               = var.athena
  s3_bucket_versioning = var.s3_bucket_versioning

  glue_role = data.terraform_remote_state.platform.outputs.role_arns
}