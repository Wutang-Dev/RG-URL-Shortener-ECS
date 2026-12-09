resource "aws_db_subnet_group" "rds_subnet_group" {
  name       = "${var.tag_name}-rds-subnet-group"
  subnet_ids = var.private_data_subnet_ids
  tags = {
    Name = "${var.tag_name}-rds-subnet-group"
  }
}
resource "aws_db_instance" "rds_instance" {
  db_name                     = var.db_name
  manage_master_user_password = true
  username                    = var.db_username
  identifier                  = "${var.tag_name}-rds-instance"
  engine                      = var.db_engine
  instance_class              = var.db_instance_class
  allocated_storage           = var.db_allocated_storage
  db_subnet_group_name        = aws_db_subnet_group.rds_subnet_group.name
  vpc_security_group_ids      = [var.rds_security_group_id]
  storage_encrypted           = true
  publicly_accessible         = false
  skip_final_snapshot         = true
  tags = {
    Name = "${var.tag_name}-rds-instance"
  }
}


