module "dashboard-instance" {
  source                      = "terraform-aws-modules/ec2-instance/aws"
  version                     = "6.3.0"
  name                        = var.dashboard_instance_name
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.dashboard.key_name
  create_security_group       = var.create_security_group
  associate_public_ip_address = true
  subnet_id                   = module.dashboard-counting-vpc.public_subnets[0]
  vpc_security_group_ids      = [module.dashboard-security-group.security_group_id]

  user_data = templatefile("${path.module}/files/dashboard-service.sh", {
    counting_private_ip = module.counting-instance.private_ip
  })

  user_data_replace_on_change = true
  tags = {
    Name = var.dashboard_instance_name
  }
}

module "counting-instance" {
  source                      = "terraform-aws-modules/ec2-instance/aws"
  version                     = "6.3.0"
  name                        = var.counting_instance_name
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.dashboard.key_name
  create_security_group       = var.create_security_group
  associate_public_ip_address = false
  subnet_id                   = module.dashboard-counting-vpc.private_subnets[0]
  vpc_security_group_ids      = [module.counting-security-group.security_group_id]

  user_data                   = file("${path.module}/files/counting-service.sh")
  user_data_replace_on_change = true
  tags = {
    Name = "Counting-instance"
  }
}