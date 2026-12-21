terraform {
  backend "s3" {}
}

module "iam" {
  source = "git::https://github.com/Adedola52/Beejan-Infrastructure-IOC-.git//modules/iam?ref=main"

  user            = var.user
  group           = var.group
  user_policy     = var.user_policy
  group_policy    = var.group_policy
  role            = var.role
  policy          = var.policy
  role_attachment = var.role_attachment
}

module "network" {
  source = "git::https://github.com/Adedola52/Beejan-Infrastructure-IOC-.git//modules/network?ref=main"

  vpc                     = var.vpc
  subnet                  = var.subnet
  igw                     = var.igw
  route                   = var.route
  route_table             = var.route_table
  route_table_association = var.route_table_association
  security_group          = var.security_group
}