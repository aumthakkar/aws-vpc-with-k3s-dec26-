resource "aws_db_instance" "my_db_instance" {
  db_name    = var.db_name
  identifier = "${var.name_prefix}-mysql-db"

  engine         = var.db_engine
  engine_version = var.db_engine_version

  username = var.db_user
  password = var.db_password

  instance_class    = var.db_instance_class
  allocated_storage = var.db_storage

  db_subnet_group_name   = aws_db_subnet_group.my_db_subnet_group.name
  vpc_security_group_ids = [aws_security_group.my_security_groups["rds"].id]

  skip_final_snapshot = true
}
