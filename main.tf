module "network" {
  source              = "./modules/network"
  vpc_cidr            = var.vpc_cidr
  public_subnets      = var.public_subnets
  private_subnets     = var.private_subnets
  azs                 = var.azs
}

module "web" {
  source             = "./modules/web"
  vpc_id             = module.network.vpc_id
  subnets            = module.network.public_subnets
  alb_subnets        = module.network.public_subnets
  instance_type      = var.web_instance_type
  ami_id             = var.web_ami_id
  desired_capacity   = var.web_desired_capacity
  min_size           = var.web_min_size
  max_size           = var.web_max_size
  sg_ids             = [module.network.web_sg_id]
  alb_sg_id          = module.network.web_alb_sg_id
}

module "app" {
  source             = "./modules/app"
  vpc_id             = module.network.vpc_id
  subnets            = module.network.private_subnets
  instance_type      = var.app_instance_type
  ami_id             = var.app_ami_id
  desired_capacity   = var.app_desired_capacity
  min_size           = var.app_min_size
  max_size           = var.app_max_size
  sg_ids             = [module.network.app_sg_id]
}

module "db" {
  source = "./modules/db"

  subnet_ids = module.network.private_db_subnets
  sg_ids     = [module.network.db_sg_id]

  allocated_storage       = var.allocated_storage
  storage_type            = var.storage_type
  engine                  = var.engine
  engine_version          = var.engine_version

  instance_class          = var.db_instance_class

  db_name                 = var.db_name
  db_username             = var.db_username
  db_password             = var.db_password

  multi_az                = var.multi_az
  publicly_accessible     = var.publicly_accessible
  backup_retention_period = var.backup_retention_period
  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot
}
