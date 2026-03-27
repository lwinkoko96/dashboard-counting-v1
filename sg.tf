module "dashboard-security-group" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "5.3.1"

  name        = var.dashboard_sg_name
  description = "Security group for dashboard service with tcp and ssh ports from public"
  vpc_id      = module.dashboard-counting-vpc.vpc_id

  ingress_with_cidr_blocks = [
    {
      from_port   = 9001
      to_port     = 9001
      protocol    = "tcp"
      description = "User-service ports"
      cidr_blocks = "0.0.0.0/0"
    },
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      description = "User-ssh login ports"
      cidr_blocks = "0.0.0.0/0"
    }
  ]
  egress_with_cidr_blocks = [
    {
      description = "Allow all outbound"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = "0.0.0.0/0"
    }
  ]

  tags = {
    Name = var.dashboard_sg_name
  }
}

module "counting-security-group" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "5.3.1"

  name        = var.counting_sg_name
  description = "Security group for counting service with tpc and ssh from dashboard service"
  vpc_id      = module.dashboard-counting-vpc.vpc_id

  ingress_with_cidr_blocks = [
    {
      from_port   = 9002
      to_port     = 9002
      protocol    = "tcp"
      description = "User-service ports"
      cidr_blocks = var.public_subnet_for_dashboard
    },
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      description = "User-ssh login ports"
      cidr_blocks = var.public_subnet_for_dashboard
    }
  ]
  egress_with_cidr_blocks = [
    {
      description = "Allow all outbound"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = "0.0.0.0/0"
    }
  ]

  tags = {
    Name = var.counting_sg_name
  }
}