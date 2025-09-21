provider "aws" {
    region = "eu-north-1"
}

resource "aws_db_instance" "myRDS" {
  db_name = "myDB"
  identifier = "my-first-rds"
  instance_class = "db.t4g.micro"
  engine = "mariadb"
  username = "bob"
  password = "password123" // not good practice, should use secret injection using vault
  port = 3306
  allocated_storage = 20  
  skip_final_snapshot = true // when you go to delete it it's going to ask if you want to take a snapshot
}