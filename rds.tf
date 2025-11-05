module "movie_rds" {
  source  = "terraform-aws-modules/rds/aws"
  version = "~> 6.3"

  identifier           = "movie-db"
  engine               = "mysql"
  engine_version       = var.db_engine_version
  family               = "mysql8.0"
  major_engine_version = "8.0"

  instance_class       = var.db_instance_class
  allocated_storage    = var.db_allocated_storage
  db_name              = var.movie_db_name
  username             = var.movie_db_username
  password             = var.movie_db_password
  port                 = 3306
  publicly_accessible  = var.publicly_accessible
  multi_az             = var.multi_az
  storage_encrypted    = true
  skip_final_snapshot  = true
  deletion_protection  = false
  create_db_subnet_group = true
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  subnet_ids             = module.vpc.private_subnets

  tags = {
    Name        = "movie-db"
    Environment = var.environment
  }
  depends_on = [ module.vpc ]
}

module "review_rds" {
  source  = "terraform-aws-modules/rds/aws"
  version = "~> 6.3"

  identifier           = "review-db"
  engine               = "mysql"
  engine_version       = var.db_engine_version
  family               = "mysql8.0"
  major_engine_version = "8.0"

  instance_class       = var.db_instance_class
  allocated_storage    = var.db_allocated_storage
  db_name              = var.review_db_name
  username             = var.review_db_username
  password             = var.review_db_password
  port                 = 3306
  publicly_accessible  = var.publicly_accessible
  multi_az             = var.multi_az
  storage_encrypted    = true
  skip_final_snapshot  = true
  deletion_protection  = false
  create_db_subnet_group = true

  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  subnet_ids             = module.vpc.private_subnets

  tags = {
    Name        = "review-db"
    Environment = var.environment
  }
  depends_on = [ module.vpc ]
}
