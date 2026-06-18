# ─────────────────────────────────────────
# RDS SUBNET GROUP
# ─────────────────────────────────────────
resource "aws_db_subnet_group" "main" {
  name       = "${var.project_name}-db-subnet-group"
  subnet_ids = [aws_subnet.private_db_1a.id, aws_subnet.private_db_1b.id]

  tags = {
    Name = "${var.project_name}-db-subnet-group"
  }
}

# ─────────────────────────────────────────
# RDS MYSQL INSTANCE
# ─────────────────────────────────────────
resource "aws_db_instance" "main" {
  identifier              = "${var.project_name}-rds-db"
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_type            = "gp2"
  db_name                 = var.db_name
  username                = var.db_username
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.main.name
  vpc_security_group_ids  = [aws_security_group.rds.id]
  publicly_accessible     = false
  skip_final_snapshot     = true
  backup_retention_period = 7
  backup_window           = "03:00-04:00"
  maintenance_window      = "Mon:04:00-Mon:05:00"
  storage_encrypted       = false
  multi_az                = false

  tags = {
    Name = "${var.project_name}-rds-db"
  }
}
