resource "aws_db_subnet_group" "this" {
  subnet_ids = var.subnet_ids 

  }



resource "aws_db_instance" "this" {
  allocated_storage      = 20
  engine                 = "postgres"
  engine_version         = "17.4"
  instance_class         = "db.t3.micro"
  db_name                = "redditdb"
  username               = "reddituser"
  password               = "redditpassword"
  vpc_security_group_ids = [var.security_group_id]
  db_subnet_group_name   = aws_db_subnet_group.this.name
  skip_final_snapshot    = true
}

