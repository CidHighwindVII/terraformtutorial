provider "aws" {
    region = "eu-north-1"
}

resource "aws_instance" "ec2" {
  ami = "ami-043339ea831b48099"
  instance_type = "t3.micro"
}

resource "aws_eip" "elasticip" {
  instance = aws_instance.ec2.id
}

output "EIP" {
  value = aws_eip.elasticip.public_ip
}