# COMPUTE VARIABLES

variable "instance" {
  type = map(object({
    instance_ami           = string
    instance_type          = string
    vpc_security_group_ids = string
    subnet_id              = string
    iam_instance_profile   = string
  }))
}

variable "instance_profile" {
  type = map(object({
    role = string
  }))
}

variable "ecs_cluster" {
  type = set(string)
}

variable "ecs_task_definition" {
  type = map(object({
    family                   = string
    cpu                      = number
    memory                   = number
    network_mode             = string
    requires_compatibilities = list(string)

    image          = string
    container_name = string
    container_port = number

    execution_role = string
  }))
}



# DATABASE VARIABLES 

variable "subnet_group" {
  type = map(object({
    subnets = list(string)
  }))
}

variable "rds" {
  type = map(object({
    engine         = string
    engine_version = string
    instance_class = string

    allocated_storage = number

    db_name  = string
    username = string
    password = string

    subnet_group   = string
    security_group = string
  }))
}



# IAM VARIABLES

variable "user" {
  type = map(list(string)
  )
  description = "This is a variable to provision aws user(s)"
}

variable "group" {
  type        = set(string)
  description = "This is a variable to provision aws group(s)"
}

variable "user_policy" {
  type = map(list(object({
    Effect   = string
    Action   = list(string)
    Resource = list(string)
  })))
  description = "This is a variable to provision user policy"
}

variable "group_policy" {
  type = map(list(object({
    Effect   = string
    Action   = list(string)
    Resource = list(string)
  })))
  description = "This is a variable to provision group policy"
}


variable "role" {
  type = map(list(object({
    Effect = string
    Principal = object({
      Service = list(string)
    })
    Action = list(string)

  })))
}


variable "policy" {
  type = map(object({
    version = string

    Statement = list(object({
      Effect = string
      Action = list(string)

      Resource = list(string)
  })) }))
}

variable "role_attachment" {
  type = map(object({
    role_name   = string
    policy_name = string
  }))
}



# NETWORK VARIABLES

variable "vpc" {
  type = map(object({
    cidr_block       = string
    instance_tenancy = string

    tags = map(string)
  }))
}

variable "subnet" {
  type = map(object({
    vpc_name          = string
    cidr_block        = string
    availability_zone = string
    tags              = map(string)
  }))
}

variable "igw" {
  type = map(object({
    vpc_name = string

    tags = map(string)
  }))
}

variable "route_table" {
  type = map(object({
    vpc_name = string
  }))
}

variable "route" {
  type = map(object({
    route_name       = string
    destination_cidr = string
    gateway_name     = string
  }))
}

variable "route_table_association" {
  type = map(object({
    subnet_name      = string
    route_table_name = string
  }))
}

variable "security_group" {
  type = map(object({
    vpc = string

    ingress = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  }))
}



#STORAGE VARIABLES


variable "s3_bucket" {
  type = map(object({
    bucket = string
  }))
}

variable "s3_bucket_versioning" {
  type = map(object({
    bucket = string
  }))
}

variable "glue_database" {
  type = set(string)
}

variable "crawler" {
  type = map(object({
    role     = string
    database = string
    bucket   = string
    folder   = string
  }))

}

variable "athena" {
  type = map(object({
    bucket = string
    folder = string
  }))

}