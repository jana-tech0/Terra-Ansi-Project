module "vpc" {
  source     = "./modules/vpc"
  vpc_cidr   = var.vpc_cidr
  vpc_name   = var.vpc_name
}

module "subnet" {
  source             = "./modules/subnet"
  vpc_id             = module.vpc.vpc_id
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones = var.availability_zones
  internet_gateway_id = module.vpc.internet_gateway_id
}

module "security_group" {
  source            = "./modules/security_group"
  vpc_id            = module.vpc.vpc_id
  sg_name           = var.sg_name
  allowed_ports     = var.allowed_ports
  allowed_cidr_blocks = var.allowed_cidr_blocks
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = var.bucket_name
}

module "ec2" {
  source               = "./modules/ec2"
  instance_count       = var.instance_count
  ami_id              = var.ami_id
  instance_type       = var.instance_type
  subnet_ids          = module.subnet.public_subnet_ids
  security_group_ids  = [module.security_group.security_group_id]
  user_data_files     = var.user_data_files
}

module "alb" {
  source              = "./modules/alb"
  alb_name            = var.alb_name
  vpc_id              = module.vpc.vpc_id
  subnet_ids          = module.subnet.public_subnet_ids
  security_group_ids  = [module.security_group.security_group_id]
  target_instance_ids = module.ec2.instance_ids
}