variable "aws_region" {}
variable "project" {}
variable "vpc_cidr" {}




variable "private_subnets" {
  type = list(string)
}

variable "instance_type" {
  default = "t3.small"
}

variable "key_name" {}
variable "strapi_image" {}
variable "public_subnet_cidrs" {
  type = list(string)
}

variable "azs" {
  type = list(string)
}