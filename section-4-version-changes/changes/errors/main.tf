provider "aws" {
    region = "eu-north-1"
}

resource "aws_instance" "ec2" {
  // instance_type = var.type
  ami = "ami-032598fcc7e9d1c7a"
}