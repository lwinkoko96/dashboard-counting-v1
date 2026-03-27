module "dashboard-counting-vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.6.0"

  name                 = var.vpc_name
  cidr                 = var.vpc_cidr
  enable_dns_hostnames = true


  public_subnets  = [var.public_subnet_for_dashboard]
  private_subnets = [var.private_subnet_for_counting]
  azs             = var.azs

  enable_nat_gateway = var.enable_nat_gateway
  single_nat_gateway = var.single_nat_gateway

  create_igw = var.create_igw

  tags                = var.vpc_tags
  public_subnet_tags  = var.public_subnet_tags
  private_subnet_tags = var.private_subnet_tags
  igw_tags            = var.igw_tags
}