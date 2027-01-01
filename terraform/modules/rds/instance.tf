resource "aws_db_instance" "forum_hub_db" {
  allocated_storage      = 10
  db_name                = "mydb"
  db_subnet_group_name   = aws_db_subnet_group.forum_hub_db.id
  vpc_security_group_ids = [aws_security_group.rds-sg.id]
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = "foo"
  parameter_group_name   = "default.mysql8.0"

  # RDS generates the master password and stores it in Secrets Manager, so it
  # never appears in the code or in the Terraform state.
  manage_master_user_password = true

  storage_encrypted       = true
  backup_retention_period = 7

  # With protection on, the database cannot be deleted. Turning it off also
  # skips the final snapshot, so a disposable environment can be destroyed.
  deletion_protection       = var.deletion_protection
  skip_final_snapshot       = !var.deletion_protection
  final_snapshot_identifier = "forum-hub-db-final"
}

resource "aws_db_subnet_group" "forum_hub_db" {
  name       = "forum-hub"
  subnet_ids = var.agent_subnet_id

  tags = {
    Name = "Forum Hub DB"
  }
}
