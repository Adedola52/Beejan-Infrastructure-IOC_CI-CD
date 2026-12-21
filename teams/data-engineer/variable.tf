
# ENVIRONMENT

variable "env" {
  type        = string
  description = "Deployment environment"
}


# STORAGE VARIABLES

variable "s3_bucket" {
  type = map(object({
    bucket = string
  }))
  description = "S3 bucket configuration"
}

variable "s3_bucket_versioning" {
  type = map(object({
    bucket = string
  }))
  description = "S3 bucket versioning configuration"
}

variable "glue_database" {
  type        = set(string)
  description = "Glue database names"
}

variable "crawler" {
  type = map(object({
    role     = string
    database = string
    bucket   = string
    folder   = string
  }))
  description = "Glue crawler configuration"
}

variable "athena" {
  type = map(object({
    bucket = string
    folder = string
  }))
  description = "Athena query results configuration"
}
