aws_region = "ap-south-1"
project    = "strapi-task"

vpc_cidr = "10.0.0.0/16"

public_subnet_cidrs = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

azs = [
  "ap-south-1a",
  "ap-south-1b"
]
private_subnets = ["10.0.11.0/24"]

instance_type = "t3.small"
key_name      = "strapi-key"
strapi_image  = "strapi/strapi:latest"